From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sketchybar-app-font: fix pnpmDeps hash
Date: Thu, 22 Jan 2026 15:42:34 +0000
Message-ID: <482586.c3785105814@nixpkgs.nixlore.dev>
In-Reply-To: <482586@nixpkgs.nixlore.dev>
References: <482586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482586#issuecomment-3785105814
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482586`
Commit: `a1656b400e77e7d02a2e8c9b407af40a30c3bd8f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sketchybar-app-font

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sketchybar-app-font

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sketchybar-app-font

error: hash mismatch in fixed-output derivation '/nix/store/jg17q0wy5gkq8ph0hpd6ibiixdsp1mms-sketchybar-app-font-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-92Z6a/X9OyvIjqtx/IZDsAfTh4Y55frDx8u9B9aNG/w=
            got:    sha256-43VIPcLNPCUMxDmWnt3fRuriOKFp7w5rzxVHdjEz3lU=
error: 1 dependencies of derivation '/nix/store/a2k486cy4bl6h6fw8fccvrj3kmsl7jra-sketchybar-app-font-2.0.51.drv' failed to build
┏━ 1 Errors:
┃ error: hash mismatch in fixed-output derivation '/nix/store/jg17q0wy5gkq8ph0hpd6ibiixdsp1mms-sketchybar-app-font-pnpm-deps.drv':
┃         likely URL: (unknown)
┃          specified: sha256-92Z6a/X9OyvIjqtx/IZDsAfTh4Y55frDx8u9B9aNG/w=
┃             got:    sha256-43VIPcLNPCUMxDmWnt3fRuriOKFp7w5rzxVHdjEz3lU=
