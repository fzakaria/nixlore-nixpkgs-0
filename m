From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone-scheme: fix cross compilation
Date: Sat, 01 Nov 2025 07:26:07 +0000
Message-ID: <457318.c3475891828@nixpkgs.nixlore.dev>
In-Reply-To: <457318@nixpkgs.nixlore.dev>
References: <457318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457318#issuecomment-3475891828
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, it built for me because `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` is set on my system. I'll fix it.
