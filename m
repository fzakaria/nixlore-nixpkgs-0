From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Sun, 10 Aug 2025 23:46:20 +0000
Message-ID: <432634.rc2265492556@nixpkgs.nixlore.dev>
In-Reply-To: <432634.patch.5c9786f64741@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev> <432634.patch.5c9786f64741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#discussion_r2265492556
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2887,11 +2889,41 @@ with haskellLib;
> [...]
> 
> -  proto3-wire = appendPatch (fetchpatch {
> -    # https://github.com/awakesecurity/proto3-wire/pull/109
> -    url = "https://github.com/awakesecurity/proto3-wire/commit/b32f3db6f8d36ea0708fb2f371f62d439ea45b42.patch";
> -    hash = "sha256-EGFyk3XawU0+zk299WGwFKB2uW9eJrCDM6NgfIKWgRY=";
> -  }) super.proto3-wire;
> +  # QuickCheck <2.15
> +  # Patching requires signing custom license

Can you open an issue?
