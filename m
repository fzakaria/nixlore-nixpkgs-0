From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Thu, 29 Jan 2026 00:12:58 +0000
Message-ID: <479390.rc2739160375@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704430974@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704430974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2739160375
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";

I'd recommend converting to a draft but leaving open. That will make it relatively easy to find for anyone else interested in getting this font packaged. :)
