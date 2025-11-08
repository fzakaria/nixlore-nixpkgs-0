From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Sat, 08 Nov 2025 00:36:30 +0000
Message-ID: <456777.rc2505915107@nixpkgs.nixlore.dev>
In-Reply-To: <456777.patch.d7446d5043f2@nixpkgs.nixlore.dev>
References: <456777@nixpkgs.nixlore.dev> <456777.patch.d7446d5043f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456777#discussion_r2505915107
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
> @@ -50,19 +46,20 @@ buildGoModule rec {
> [...]
> +    "-X main.version=${finalAttrs.version}"
>    ];
>  
>    subPackages = [ "." ];
>  
> -  vendorHash = "sha256-Dtqy4TILN+7JXiHKHDdjzRTsT8jZYG5sPudxhd8znXY=";
> -
>    meta = with lib; {

I think this `with lib;` isn't needed anymore now, is it?
