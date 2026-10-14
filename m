From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 17:22:19 +0000
Message-ID: <573885.rc4274028263@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274028263
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rdc/default.nix b/pkgs/development/rocm-modules/rdc/default.nix
> @@ -64,19 +64,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>    sourceRoot = "${finalAttrs.src.name}/projects/rdc";
>  
>    patches = [
> -    # https://github.com/ROCm/rocm-systems/pull/2423
> -    ./fix-cmake-cxxflags.patch
>      # https://github.com/ROCm/rocm-systems/pull/2424
> +    # (PR 2423, CMAKE_CXX_FLAGS after project(), is merged in therock-10.1)

Incorrect comment.
