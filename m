From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Sun, 10 Aug 2025 04:53:44 +0000
Message-ID: <432411.rc2265113541@nixpkgs.nixlore.dev>
In-Reply-To: <432411.patch.01227a902cb5@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev> <432411.patch.01227a902cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#discussion_r2265113541
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -53,44 +53,45 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ]
> +  );
>  
>    cmakeFlags = [
>      (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
>      (lib.cmakeFeature "USE_LINKER" "lld")
> -    (lib.cmakeBool "ENABLE_LTO" true)
> -    (lib.cmakeBool "ENABLE_ASSERTIONS" false)

These were removed as they were the default in FEX anyway.
