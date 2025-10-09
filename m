From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix multiple-output derivation
Date: Thu, 09 Oct 2025 19:19:34 +0000
Message-ID: <450383.c3387202597@nixpkgs.nixlore.dev>
In-Reply-To: <450383@nixpkgs.nixlore.dev>
References: <450383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450383#issuecomment-3387202597
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450383`
Commit: [`0b3a76f8ea452addb1172e718139148bdd3195e3`](https://github.com/NixOS/nixpkgs/commit/0b3a76f8ea452addb1172e718139148bdd3195e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b3a76f8ea452addb1172e718139148bdd3195e3..pull/450383/head))
Merge: [`d951a8409d06a8b3be7196060af49e71900b1714`](https://github.com/NixOS/nixpkgs/commit/d951a8409d06a8b3be7196060af49e71900b1714)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18386108832

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450383-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/h14c8c9sjd2rbrv8rwpallk8rw4hfizb-wasmtime-37.0.2 \
  /nix/store/14hxq90ax4bg9afswym3265mjr19nxf4-wasmtime-37.0.2-dev \
  /nix/store/ynzq1dbjhkigzzqii7hknd698d6r6gcm-wasmtime-37.0.2-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450383-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/xmv8lwfslal4n8q0dghkdwwvk3pj3cwy-wasmtime-37.0.2 \
  /nix/store/vrmlqmij3dwxvjnlmhaa9qpvl30qds7f-wasmtime-37.0.2-dev \
  /nix/store/0wkm7fpqcxbx461l25hpj1bd4082s5fn-wasmtime-37.0.2-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450383-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/083higppnkl2wjhynmry87rlfwp7kgqs-wasmtime-37.0.2 \
  /nix/store/1hc63snwhira51pkyaw4cvdqirj41qqg-wasmtime-37.0.2-dev \
  /nix/store/0yivs603r2720549px9p45sfcs47qrly-wasmtime-37.0.2-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450383-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/127gnjwgm0mnhcq6pfy8h5g2iild53fs-wasmtime-37.0.2 \
  /nix/store/bvf5q4vrs15mpwpd9f78ggjznwlxhmzb-wasmtime-37.0.2-dev \
  /nix/store/8kk60c8gyhl41zbzdr4k14aqqs2s7lfb-wasmtime-37.0.2-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib
