From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Sat, 14 Nov 2026 11:11:10 +0000
Message-ID: <571722.rc4573250995@nixpkgs.nixlore.dev>
In-Reply-To: <571722.rc4565839435@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.rc4565839435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4573250995
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
> @@ -0,0 +1,321 @@
> [...]
> +  rustPlatform,
> +  spirv-headers,
> +  vulkan-headers,
> +  vulkan-loader,
> +
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +  cudaPackages ? { },

Done.
