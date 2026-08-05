From: "jakumule" <jakumule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbz: 1.2.15 -> 2.0.2
Date: Wed, 05 Aug 2026 20:05:56 +0000
Message-ID: <542241.rc3723655938@nixpkgs.nixlore.dev>
In-Reply-To: <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
References: <542241@nixpkgs.nixlore.dev> <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542241#discussion_r3723655938
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -1,99 +1,111 @@
> [...]
> +    "qbz"
> +  ];
>  
>    env.LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
>  
>    nativeBuildInputs = [
> -    cargo-tauri.hook
>      clang

Why do you need clang, cmake and nasm ?
It compile just fine without (at least on x86_64-linux)
Maybe a comment so we know
