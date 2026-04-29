From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pygame-ce: 2.5.6 -> 2.5.7, & more fixes
Date: Wed, 29 Apr 2026 12:33:31 +0000
Message-ID: <514437.rc3160979324@nixpkgs.nixlore.dev>
In-Reply-To: <514437.rc3160885068@nixpkgs.nixlore.dev>
References: <514437@nixpkgs.nixlore.dev> <514437.rc3160885068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514437#discussion_r3160979324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
> @@ -50,52 +62,66 @@ buildPythonPackage rec {
> [...]
>            "${lib.getLib dep}/lib"
> -        ]) buildInputs
> +        ]) finalAttrs.buildInputs
>        );
>      })
> -
> -    # https://github.com/pygame-community/pygame-ce/pull/3680#issuecomment-3796052119
> -    ./skip-failing-tests.patch

Good catch: https://github.com/NixOS/nixpkgs/pull/514724
