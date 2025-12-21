From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Sun, 21 Dec 2025 15:45:15 +0000
Message-ID: <450796.rc2637908088@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2637705498@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2637705498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2637908088
X-GitHub-Login: Ericson2314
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

I believe so. If GCC did support the platform I would just create one attribute for each compile.
