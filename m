From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Sun, 21 Dec 2025 09:29:15 +0000
Message-ID: <450796.rc2637705498@nixpkgs.nixlore.dev>
In-Reply-To: <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2637705498
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -341,32 +341,48 @@ rec {
> [...]
> +  # mingw-w64 with ucrt for Aarch64, default compiler (which is LLVM
> +  # because GCC does not support this platform yet).
> +  mingw-ucrt-aarch64 = {
>      config = "aarch64-w64-mingw32";
>      libc = "ucrt";
>      rust.rustcTarget = "aarch64-pc-windows-gnullvm";
>      useLLVM = true;
>    };

Is this still an issue with gcc not supporting these platforms yet?
