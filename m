From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Sun, 06 Sep 2026 11:28:40 +0000
Message-ID: <560004.rc3943795208@nixpkgs.nixlore.dev>
In-Reply-To: <560004.rc3943771659@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev> <560004.rc3943771659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004#discussion_r3943795208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "JAX XLA PJRT Plugin for NVIDIA GPUs";
> +    homepage = "https://github.com/jax-ml/jax/tree/main/jax_plugins/cuda";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ natsukium ];

Sure, this was a mistake. Done.
