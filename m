From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 19 Nov 2026 03:49:17 +0000
Message-ID: <577286.rc4624091168@nixpkgs.nixlore.dev>
In-Reply-To: <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4624091168
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc
> +    wasm-bindgen-cli_0_2_130
> +  ];
> +
> +  env = {
> +    # C code in the rust dependencies is compiled for wasm too, which needs a compiler and archiver that target it

```suggestion
    # we need an unwrapped clang/llvm-ar to build for target wasm32
```
