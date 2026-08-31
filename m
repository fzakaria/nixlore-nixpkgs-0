From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Mon, 31 Aug 2026 16:14:08 +0000
Message-ID: <558134.c5481117675@nixpkgs.nixlore.dev>
In-Reply-To: <558134@nixpkgs.nixlore.dev>
References: <558134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558134#issuecomment-5481117675
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin I was looking at this nice hack that migrates all libretro-related packages to by-name.

As far as I understood, it creates a dummy `package.nix` to silence nixpkgs-vet, and then redirects everything else to `packages.nix`.

Do you think it is worth to try something like this for Emacs?
