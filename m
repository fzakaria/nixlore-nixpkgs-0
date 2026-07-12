From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: require big-parallel to fix build
Date: Sun, 12 Jul 2026 16:33:01 +0000
Message-ID: <541088.c4951928638@nixpkgs.nixlore.dev>
In-Reply-To: <541088@nixpkgs.nixlore.dev>
References: <541088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541088#issuecomment-4951928638
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure this will actually solve the issue but the `godot` package has a similar fix: https://github.com/NixOS/nixpkgs/blob/96625f67b391f883268a44f676fcf557b50688e0/pkgs/development/tools/godot/common.nix#L774-L777
