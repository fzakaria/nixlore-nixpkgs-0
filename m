From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Thu, 14 May 2026 17:36:12 +0000
Message-ID: <518140.rc3243165362@nixpkgs.nixlore.dev>
In-Reply-To: <518140.rc3226657001@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.rc3226657001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3243165362
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3351,6 +3351,22 @@ with haskellLib;
> [...]
> +
> +  # 2026-05-10: Remove again, when hackage bump is recent enough
> +  botan-bindings = warnAfterVersion "0.3.0.0" (
> +    overrideCabal {
> +      version = "0.3.0.0";
> +      sha256 = "sha256-tsarIc3LcUKPgSWZ+xcGPWGO2f9OF6SWHB6nmX/vJYw=";
> +    } super.botan-bindings
> +  );

If you find a good-and-right way (TM) to do this, I would have also use for that in some other patch I'm trying to fix LiquidHaskell
