From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Sun, 30 Aug 2026 02:41:41 +0000
Message-ID: <557179.rc3888283005@nixpkgs.nixlore.dev>
In-Reply-To: <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev> <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#discussion_r3888283005
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
> @@ -3,13 +3,11 @@
>    fetchFromGitLab,
>    rustPlatform,
>    rustc,
> -  wasm-pack,
> -  wasm-bindgen-cli_0_2_95,
>    binaryen,

```suggestion
  writableTmpDirAsHomeHook,
  binaryen,
```
