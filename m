From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix compilation against gcc15
Date: Sat, 13 Sep 2025 15:58:09 +0000
Message-ID: <442631.rc2346806869@nixpkgs.nixlore.dev>
In-Reply-To: <442631.patch.5e6640dda7ce@nixpkgs.nixlore.dev>
References: <442631@nixpkgs.nixlore.dev> <442631.patch.5e6640dda7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442631#discussion_r2346806869
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # fixes cross-compilation to riscv64-linux
>      ./time-1.9-implicit-func-decl-clang.patch
> +    # fix compilation with gcc15
> +    ./time-fix-compiling-with-GCC15.patch

Let’s fetch from https://src.fedoraproject.org/rpms/time/raw/191440912c2e9a63af87802e507ca3ccb923e805/f/time-1.9-Fix-compiling-with-GCC15.patch instead, which will also include the author information distinct from the `Signed-off-by`?
