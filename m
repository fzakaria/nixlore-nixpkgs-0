From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 09:57:05 +0000
Message-ID: <489526.rc2863505452@nixpkgs.nixlore.dev>
In-Reply-To: <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2863505452
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,144 @@
> [...]
> +      name = "librusty_v8-llvm-toolchain";
> +      paths = [
> +        llvmPackages.clang-unwrapped.lib
> +        llvmPackages.clang
> +        llvmPackages.clang-unwrapped
> +        llvmPackages.llvm
> +        llvmPackages.lld
> +      ];

please move this block to the `let` like done with `rustToolchain`
