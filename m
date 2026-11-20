From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidndkPkgs: 27 -> 30, androidndkPkgs_27: drop, androidndkPkgs_30: init
Date: Fri, 20 Nov 2026 14:24:22 +0000
Message-ID: <590878.rc4643574600@nixpkgs.nixlore.dev>
In-Reply-To: <590878.patch.c6a751564cb4@nixpkgs.nixlore.dev>
References: <590878@nixpkgs.nixlore.dev> <590878.patch.c6a751564cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590878#discussion_r4643574600
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
> @@ -53,7 +53,7 @@ let
>  in
>  
>  lib.recurseIntoAttrs {
> -  "27" = makeNdkPkgs "27.0.12077973" pkgs.llvmPackages_18;
>    "28" = makeNdkPkgs "28.0.13004108" pkgs.llvmPackages_19;
>    "29" = makeNdkPkgs "29.0.14206865" pkgs.llvmPackages_21;

28 and 29 are also eol, since 30 is the latest lts. we can drop those here as well if y'all wish.

fair warning, we will likely come for 28 in the coming months in an effort to drop llvm 19 for 27.05.
