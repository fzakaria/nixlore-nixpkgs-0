From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 18:20:48 +0000
Message-ID: <445490.rc2373122021@nixpkgs.nixlore.dev>
In-Reply-To: <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev> <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#discussion_r2373122021
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -33,12 +33,34 @@ rustPlatform.buildRustPackage rec {
>      zlib
>    ];
>  
> +  checkType = "debug";

add comment explaining why this is needed :)
