From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Sun, 16 Nov 2025 11:15:38 +0000
Message-ID: <459465.rc2531831449@nixpkgs.nixlore.dev>
In-Reply-To: <459465.rc2506982088@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev> <459465.rc2506982088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#discussion_r2531831449
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -341,6 +341,33 @@ self: super:
> [...]
>          ]);
>      }) super.botan-low;
> +
> +    # 2025-11-07: Broken since 2015 - https://github.com/NixOS/nixpkgs/pull/459465
> +    hamid = markBroken super.hamid;
> +    # 2025-11-07: Broken since 2016 - https://github.com/NixOS/nixpkgs/pull/459465
> +    huckleberry = markBroken super.huckleberry;
> +    log = markBroken super.log;

Already in `broken.yaml`.
