From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 26.1.13 -> 26.2.6
Date: Sun, 15 Feb 2026 14:56:42 +0000
Message-ID: <490676.rc2809486153@nixpkgs.nixlore.dev>
In-Reply-To: <490676.rc2809470545@nixpkgs.nixlore.dev>
References: <490676@nixpkgs.nixlore.dev> <490676.rc2809470545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490676#discussion_r2809486153
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
> @@ -13,18 +13,18 @@
>    ],
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo126Module (finalAttrs: {

No it require go 1.25.7 but buildGoModule uses go 1.25.5. I can also do a substituteInPlace if this is a problem, I did that at first and it builds fine on 1.25.5.
