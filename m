From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 26.1.13 -> 26.2.6
Date: Sun, 15 Feb 2026 14:52:30 +0000
Message-ID: <490676.rc2809470545@nixpkgs.nixlore.dev>
In-Reply-To: <490676.patch.5f2aeeea1e49@nixpkgs.nixlore.dev>
References: <490676@nixpkgs.nixlore.dev> <490676.patch.5f2aeeea1e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490676#discussion_r2809470545
X-GitHub-Login: GaetanLepage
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

It doesn't build with `buildGoModule`?
Also, the linked issue mentions the stable nix channel, not unstable. So this will need to be backported.
