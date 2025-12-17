From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: init at 0.1.6
Date: Wed, 17 Dec 2025 23:27:30 +0000
Message-ID: <471659.rc2628960954@nixpkgs.nixlore.dev>
In-Reply-To: <471659.patch.9f9d0e6402d3@nixpkgs.nixlore.dev>
References: <471659@nixpkgs.nixlore.dev> <471659.patch.9f9d0e6402d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471659#discussion_r2628960954
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/fetchers.nix b/pkgs/by-name/br/brioche/fetchers.nix
> @@ -0,0 +1,20 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +}:
> +
> +{
> +  fetchLibrustyV8 =

Can we dedup this? Already have a bunch of packages all vendoring their own implementation.
