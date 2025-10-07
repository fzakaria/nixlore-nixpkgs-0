From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 37.0.1 -> 37.0.2
Date: Tue, 07 Oct 2025 18:10:40 +0000
Message-ID: <449582.c3378022612@nixpkgs.nixlore.dev>
In-Reply-To: <449582@nixpkgs.nixlore.dev>
References: <449582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449582#issuecomment-3378022612
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449582`
Commit: [`04b4309fe65ec7a8824ebcf666043a97b3a226ed`](https://github.com/NixOS/nixpkgs/commit/04b4309fe65ec7a8824ebcf666043a97b3a226ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04b4309fe65ec7a8824ebcf666043a97b3a226ed..pull/449582/head))
Merge: [`acc455c432b58f04557dca40fc5a794f095ff135`](https://github.com/NixOS/nixpkgs/commit/acc455c432b58f04557dca40fc5a794f095ff135)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18321345817

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449582-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/49fi478im62ia69sp8zdrxml7jn97cl5-wasmtime-37.0.2 \
  /nix/store/z9nxbcm86khs9d43hi5vz067rz3pv86c-wasmtime-37.0.2-dev
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449582-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/zi9ljgm6nq967w3zl1wq7rs452m7p4di-wasmtime-37.0.2 \
  /nix/store/2ay1dgc0nb19rnhdxkbz2jvxp7xixv7q-wasmtime-37.0.2-dev
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449582-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/qqx91br48f2kbyll5linz505qhh2s1w4-wasmtime-37.0.2 \
  /nix/store/fy1zildiywpiy513rdwkcwcjsmfxr7m1-wasmtime-37.0.2-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449582-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/p9gn5acmr818sw3s1rbf50zmnp72zxq7-wasmtime-37.0.2 \
  /nix/store/jjga9z53nc723nf7y78cks00qn5wly4a-wasmtime-37.0.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev
