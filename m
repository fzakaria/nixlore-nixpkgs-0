From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: Introduce FSFAP license
Date: Tue, 04 Aug 2026 05:47:14 +0000
Message-ID: <548876.rc3709784289@nixpkgs.nixlore.dev>
In-Reply-To: <548876.rc3707555640@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev> <548876.rc3707555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876#discussion_r3709784289
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -35,10 +35,7 @@ let
>        # https://invent.kde.org/kdevelop/kdevelop/-/blob/master/LICENSES/LicenseRef-MIT-KDevelop-Ideal.txt
>        "LicenseRef-MIT-KDevelop-Ideal" = lib.licenses.mit;
>  
> -      "FSFAP" = {
> -        spdxId = "FSFAP";
> -        fullName = "FSF All Permissive License";
> -      };
> +      "FSFAP" = lib.licenses.fsfap;

How come ? I still see some instances of that key in [pkgs/kde/generated/licenses.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/generated/licenses.json#L1376)
