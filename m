From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 19:52:31 +0000
Message-ID: <435514.rc2292001462@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291403627@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291403627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2292001462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16006,9 +16006,7 @@ with pkgs;
>  
>    xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
>  
> -  newlib = callPackage ../development/misc/newlib { };
> -
> -  newlib-nano = callPackage ../development/misc/newlib {
> +  newlib-nano = newlib.override {

> Moving overrides to `pkgs/by-name` breaks the API surface.

Not exactly sure what you mean here.
