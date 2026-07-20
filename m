From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] middleclick: init at 3.2.0
Date: Mon, 20 Jul 2026 09:31:05 +0000
Message-ID: <543327.c5020757397@nixpkgs.nixlore.dev>
In-Reply-To: <543327@nixpkgs.nixlore.dev>
References: <543327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543327#issuecomment-5020757397
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not build this from source? Seems like it'd be very simple from upstreams instructions

@Uzlkav Yeah, I would also prefer building from source, but then we lose codesigning for the .app bundle. I saw tha other projects like `iterm2` and `lulu` are also packaged this way, probably for the same reason, so I ended up with wrapping the github release files.
