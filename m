From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm_of_ocaml-compiler: don't strip
Date: Mon, 24 Nov 2025 14:40:53 +0000
Message-ID: <464593.c3571130263@nixpkgs.nixlore.dev>
In-Reply-To: <464593@nixpkgs.nixlore.dev>
References: <464593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464593#issuecomment-3571130263
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464593`
Commit: [`2444c6e2b4a039e1fbc2c8a5d3e698ab33c17fbd`](https://github.com/NixOS/nixpkgs/commit/2444c6e2b4a039e1fbc2c8a5d3e698ab33c17fbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2444c6e2b4a039e1fbc2c8a5d3e698ab33c17fbd..pull/464593/head))
Merge: [`f2aaf93aaa47c87f2f998d3822d7d24ec9bce56e`](https://github.com/NixOS/nixpkgs/commit/f2aaf93aaa47c87f2f998d3822d7d24ec9bce56e)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19637824076

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464593-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/h2az03m6h3kg36547s82akjvsbwjayxg-ocaml5.3.0-wasm_of_ocaml-compiler-6.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464593-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/45bh2x0ny8yw3dzdhbwz82g8lfns542l-ocaml5.3.0-wasm_of_ocaml-compiler-6.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464593-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5p7v007yc0z80chlghi9jw4x5v6a5ylv-ocaml5.3.0-wasm_of_ocaml-compiler-6.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464593-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/57lvqbxlkiqg78mppz2hdix0mgcx7s9x-ocaml5.3.0-wasm_of_ocaml-compiler-6.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.wasm_of_ocaml-compiler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.wasm_of_ocaml-compiler

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.wasm_of_ocaml-compiler

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.wasm_of_ocaml-compiler
