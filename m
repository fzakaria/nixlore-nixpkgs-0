From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: migrate to by-name
Date: Mon, 25 Aug 2025 13:20:56 +0000
Message-ID: <435073.rc2298089636@nixpkgs.nixlore.dev>
In-Reply-To: <435073.patch.bebfb35f6776@nixpkgs.nixlore.dev>
References: <435073@nixpkgs.nixlore.dev> <435073.patch.bebfb35f6776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435073#discussion_r2298089636
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
> @@ -38,48 +27,52 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "2.0.0";
> +  version = "1.7.10";

is this intended?
