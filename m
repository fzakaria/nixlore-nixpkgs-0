From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.27.0 -> 2.28.1
Date: Fri, 14 Aug 2026 08:32:48 +0000
Message-ID: <552487.rc3782253539@nixpkgs.nixlore.dev>
In-Reply-To: <552487.patch.cc295966e740@nixpkgs.nixlore.dev>
References: <552487@nixpkgs.nixlore.dev> <552487.patch.cc295966e740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552487#discussion_r3782253539
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -13,14 +13,14 @@
>  
>  buildNpmPackage (finalAttrs: {
>    pname = "zennotes-desktop";
> -  version = "2.27.0";
> -  npmDepsHash = "sha256-cSotsEeJp2/5t7me8ETs+1URHfUoM1boY5lsjUEi8WI=";
> +  version = "2.28.1";
> +  npmDepsHash = "sha256-UJQMlmDM17f0TreR8kUvZBOMzoNGFV+uxUs8WXr2XfU=";

This hash from ZenNotes repo
```suggestion
  npmDepsHash = "sha256-UXjyWfjdFLg1fjq0BGdEv7zsyNgt5EbVkWbaz6aEYFc=";
```
