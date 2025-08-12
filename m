From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 11:47:03 +0000
Message-ID: <427944.rc2269585988@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2269585988
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
> @@ -1,25 +1,24 @@
> [...]
> +    #   # TODO: can we prune the generated instances down to only what in practice are used with popular models
> +    #   # when using flash-attention + MHA kernels?
> +    #   targets = [
> +    #     "device_mha_instance"
> +    #   ];
> +    #   requiredSystemFeatures = [ "big-parallel" ];
> +    #   extraCmakeFlags = [ "-DHIP_CLANG_NUM_PARALLEL_JOBS=2" ];
> +    # };

should be proper delete if can confirm we can drop CK's MHA parts
