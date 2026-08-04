From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: Introduce FSFAP license
Date: Tue, 04 Aug 2026 06:50:20 +0000
Message-ID: <548876.rc3710093219@nixpkgs.nixlore.dev>
In-Reply-To: <548876.rc3707555640@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev> <548876.rc3707555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876#discussion_r3710093219
X-GitHub-Login: jopejoe1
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

The `mapAtrrs'` a few lines above already handles licenses included in `lib.licenses`.
