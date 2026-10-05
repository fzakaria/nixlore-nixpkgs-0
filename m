From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensubdiv: backport fix for CUDA 13 build; adopt
Date: Mon, 05 Oct 2026 14:27:41 +0000
Message-ID: <565893.rc4185112315@nixpkgs.nixlore.dev>
In-Reply-To: <565893.patch.504b1b019aef@nixpkgs.nixlore.dev>
References: <565893@nixpkgs.nixlore.dev> <565893.patch.504b1b019aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565893#discussion_r4185112315
X-GitHub-Login: GaetanLepage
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

Can you please add a link to the corresponding PR?
