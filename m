From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensubdiv: backport fix for CUDA 13 build; adopt
Date: Thu, 08 Oct 2026 20:31:50 +0000
Message-ID: <565893.rc4223835968@nixpkgs.nixlore.dev>
In-Reply-To: <565893.rc4185112315@nixpkgs.nixlore.dev>
References: <565893@nixpkgs.nixlore.dev> <565893.rc4185112315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565893#discussion_r4223835968
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
> @@ -70,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # Prevent CMake from generating a redundant nested path like /nix/store/.../nix/store/...
>      ./cmake-config.patch
> +
> +    (fetchpatch2 {

It’s pretty easy to get to from the (non-patch) commit URL, but sure, added and pushed.
