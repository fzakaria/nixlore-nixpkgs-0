From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: add riscv64-linux support
Date: Sun, 12 Jul 2026 17:57:17 +0000
Message-ID: <533574.rc3566816689@nixpkgs.nixlore.dev>
In-Reply-To: <533574.patch.796577f77f99@nixpkgs.nixlore.dev>
References: <533574@nixpkgs.nixlore.dev> <533574.patch.796577f77f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533574#discussion_r3566816689
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -100,6 +100,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
>    # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
>    env.RUSTY_V8_ARCHIVE = librusty_v8;
> +  # workaround for riscv64 because has no pre-generated bindings.

```suggestion
  # Workaround for riscv64 because it has no pre-generated bindings.
```
