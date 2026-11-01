From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Fix and regenerate transitive broken packages
Date: Sun, 01 Nov 2026 13:18:03 +0000
Message-ID: <581743.rc4435786024@nixpkgs.nixlore.dev>
In-Reply-To: <581743.rc4435762316@nixpkgs.nixlore.dev>
References: <581743@nixpkgs.nixlore.dev> <581743.rc4435762316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581743#discussion_r4435786024
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -446834,7 +446877,7 @@ self: {
>        description = "Lua, an embeddable scripting language";
>        license = lib.meta.getLicenseFromSpdxId "MIT";
>      }
> -  ) { inherit (pkgs) lua5_4; };
> +  ) { lua = null; };

kk, dropping.
