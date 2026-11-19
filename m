From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Thu, 19 Nov 2026 10:27:51 +0000
Message-ID: <571722.rc4627371955@nixpkgs.nixlore.dev>
In-Reply-To: <571722.rc4625070422@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.rc4625070422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4627371955
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
> @@ -0,0 +1,370 @@
> [...]
> +  runtime = skippy-native-runtime.override {
> +    inherit
> +      cudaSupport
> +      rocmSupport
> +      vulkanSupport
> +      rocmGpuTargets
> +      ;
> +  };

Done: mesh-llm and skippy now take skippy-native-runtime as it is, so the backend comes from the nixpkgs config. The module docs show overriding skippy-native-runtime for Vulkan or a CUDA 12 build. No derivation changed in any config.
