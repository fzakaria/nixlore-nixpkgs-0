From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: add `binutils` dependency
Date: Wed, 19 Nov 2025 10:11:07 +0000
Message-ID: <462846.rc2541361249@nixpkgs.nixlore.dev>
In-Reply-To: <462846@nixpkgs.nixlore.dev>
References: <462846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462846#discussion_r2541361249
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -107,6 +108,7 @@ let
>        xxHash
>        xz
>        zstd
> +      binutils

Putting it here does nothing.

Please try to substitute these two to absolute path of `as`, and try if it works:

https://github.com/rizinorg/rizin/blob/fac0ea5a44b69b42b25878e7f6340daac1a4ce74/librz/arch/p/asm/asm_x86_as.c#L12
https://github.com/rizinorg/rizin/blob/fac0ea5a44b69b42b25878e7f6340daac1a4ce74/librz/arch/p/asm/asm_ppc_as.c#L11
