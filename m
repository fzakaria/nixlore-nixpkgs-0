From: "karpfediem" <karpfediem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Sat, 08 Nov 2025 08:20:18 +0000
Message-ID: <456777.rc2506407635@nixpkgs.nixlore.dev>
In-Reply-To: <456777.rc2505915107@nixpkgs.nixlore.dev>
References: <456777@nixpkgs.nixlore.dev> <456777.rc2505915107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456777#discussion_r2506407635
X-GitHub-Login: karpfediem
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

Thanks for reviewing :) Yes, that's correct - removed it
