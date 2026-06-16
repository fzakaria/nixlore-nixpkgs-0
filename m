From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages: update to 25.0.3
Date: Tue, 16 Jun 2026 21:18:34 +0000
Message-ID: <532471.rc3424097569@nixpkgs.nixlore.dev>
In-Reply-To: <532471.patch.ae4069a9b533@nixpkgs.nixlore.dev>
References: <532471@nixpkgs.nixlore.dev> <532471.patch.ae4069a9b533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532471#discussion_r3424097569
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
> @@ -6,20 +6,16 @@
> [...]
> +      hash = "sha256-LG5e9jCExfOcZ8v1wz0jyFLfhI0QzVDXbmZ//5yc8rw=";
> +      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.3_linux-aarch64_bin.tar.gz";
>      };
>      "x86_64-linux" = {
> -      hash = "sha256-1KsCuhAp5jnwM3T9+RwkLh0NSQeYgOGvGTLqe3xDGDc=";
> -      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.1_linux-x64_bin.tar.gz";
> -    };
> -    "x86_64-darwin" = {

> Deprectation Notice: Support for macOS x64 is deprecated. Version 25.0.1 and October CPU 2025 are the last releases that supports this hardware architecture. In future, GraalVM will only support macOS on AArch64 (Apple Silicon).

Same thing happened to truffleruby
