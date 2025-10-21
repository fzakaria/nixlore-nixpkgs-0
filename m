From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goverlay: 1.3-2 -> 1.6.1, pascube: init at 1.5.1
Date: Tue, 21 Oct 2025 16:57:46 +0000
Message-ID: <451539.c3427771442@nixpkgs.nixlore.dev>
In-Reply-To: <451539@nixpkgs.nixlore.dev>
References: <451539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451539#issuecomment-3427771442
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use autopatchelfHook for some of the dependencies like libX11 and libGL. It also removes the use of `NIX_LDFLAGS = "-lGLU -lGL -rpath ${lib.makeLibraryPath buildInputs}";` to get everything linked properly.
