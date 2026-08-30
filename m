From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Sun, 30 Aug 2026 02:39:07 +0000
Message-ID: <557179.rc3888278862@nixpkgs.nixlore.dev>
In-Reply-To: <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev> <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#discussion_r3888278862
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
> @@ -18,31 +16,33 @@ rustPlatform.buildRustPackage {
> [...]
> -  cargoHash = "sha256-EM/THiR0NV4N3mFGjRYe1cpaF82rCYnOPLxv67BronU=";
> +  cargoHash = "sha256-rJDy0gbtIGM5q6w0tfgIE09HW1lQ9pEL9o+LSdX6RyU=";
>  
>    nativeBuildInputs = [
> -    wasm-pack
> -    wasm-bindgen-cli_0_2_95
>      binaryen
>      rustc.llvmPackages.lld

```suggestion
    rustc.llvmPackages.lld
    writableTmpDirAsHomeHook
```
