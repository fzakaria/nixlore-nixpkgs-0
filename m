From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg-tool: 2025-12-16 -> 2026-07-27, vcpkg: 2026.06.24 -> 2026.07.29
Date: Thu, 20 Aug 2026 16:06:20 +0000
Message-ID: <552097.rc3823275827@nixpkgs.nixlore.dev>
In-Reply-To: <552097.patch.8d81c1abb4b0@nixpkgs.nixlore.dev>
References: <552097@nixpkgs.nixlore.dev> <552097.patch.8d81c1abb4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552097#discussion_r3823275827
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -40,17 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      cmakerc
> +    curl

Why do we need curl? Is it to allow vcpkg to download CMake or is it a new required dependency?
