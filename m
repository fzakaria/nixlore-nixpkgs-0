From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Fri, 29 May 2026 16:44:57 +0000
Message-ID: <495824.rc3325732780@nixpkgs.nixlore.dev>
In-Reply-To: <495824.rc3325530036@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev> <495824.rc3325530036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#discussion_r3325732780
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
> @@ -46,8 +48,5 @@ rustPlatform.buildRustPackage rec {
>        mit
>      ];
>      maintainers = with lib.maintainers; [ nickcao ];
> -    # llvm-sys crate locates llvm by calling llvm-config
> -    # which is not available when cross compiling
> -    broken = stdenv.buildPlatform != stdenv.hostPlatform;

Interesting, thank you!
