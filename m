From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Wed, 18 Nov 2026 06:51:12 +0000
Message-ID: <589629.rc4610136248@nixpkgs.nixlore.dev>
In-Reply-To: <589629.rc4608215688@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev> <589629.rc4608215688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#discussion_r4610136248
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./aiter-no-git-checkout.patch
> +    ./triton-3.9-composed-tensors.patch

Thanks, @abkein ! I updated the PR with this and will follow this in the future.
