From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Sat, 02 May 2026 06:32:14 +0000
Message-ID: <513476.c4363171585@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4363171585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build --keep-going -A haskellPackages.warp --option sandbox false`

That doesn't work for me, because I only have access to a remote darwin builder, where nix does not relay that option.

When I run nixpkgs-review, I need to do stuff like copying the `.drv` file onto the builder, then logging into the builder via SSH, building it manually, then trying again, etc.
