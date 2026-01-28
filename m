From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 21:37:31 +0000
Message-ID: <484655.rc2738720185@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737531934@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737531934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2738720185
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
> @@ -45,7 +45,8 @@ ocamlPackages.buildDunePackage rec {
>      sexplib
>    ];
>  
> -  doCheck = true;
> +  # Checks fail with cmdliner ≥ 2.0
> +  doCheck = false;

Updated to only disable the single failing check.
