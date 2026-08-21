From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.11.0 -> 0.11.1
Date: Fri, 21 Aug 2026 15:53:21 +0000
Message-ID: <553714.rc3831692818@nixpkgs.nixlore.dev>
In-Reply-To: <553714.patch.c9a9c76fa741@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev> <553714.patch.c9a9c76fa741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714#discussion_r3831692818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
> @@ -90,15 +90,21 @@ buildPythonPackage (finalAttrs: {
> [...]
>    meta = {
>      description = "JAX XLA PJRT Plugin for NVIDIA GPUs";
>      homepage = "https://github.com/jax-ml/jax/tree/main/jax_plugins/cuda";
>      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ natsukium ];
> -    platforms = lib.platforms.linux;
> +    # Keep in sync with `src` above

Why not use lib.attrNames instead?
