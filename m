From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicr: fix build with sys lib
Date: Sun, 08 Nov 2026 17:38:03 +0000
Message-ID: <585017.rc4507133513@nixpkgs.nixlore.dev>
In-Reply-To: <585017.patch.c805633012b1@nixpkgs.nixlore.dev>
References: <585017@nixpkgs.nixlore.dev> <585017.patch.c805633012b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585017#discussion_r4507133513
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
> @@ -22,6 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-+HbzMHq3OCuF+RCGXaLSbN4+xcFTYyKUI54advFKcEU=";
>  
> +  # Do not vendor Oniguruma
> +  env.RUSTONIG_SYSTEM_LIBONIG = true;

not really sure
