From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 08:28:37 +0000
Message-ID: <484792.rc2871127427@nixpkgs.nixlore.dev>
In-Reply-To: <484792.patch.691e49259092@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.patch.691e49259092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2871127427
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/half/default.nix b/pkgs/development/rocm-modules/half/default.nix
> @@ -9,7 +9,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "half";
> -  version = "7.1.1";
> +  version = "7.2.0";

no hash update here. Was it re-released the same?
