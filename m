From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:26:25 +0000
Message-ID: <461699.rc2989031136@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.67e8d5401327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2989031136
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/tests.nix b/pkgs/games/cataclysm-dda/tests.nix

It might be better to set this in `passthru.tests` in `mkCataclysm.nix`, because otherwise you're essentially keeping a list of games twice.

Nit: the mods test is just `symlinkJoin`-ing with a tarball from github, basically. I don't think that really tests anything except for "it can copy files around" 😅
