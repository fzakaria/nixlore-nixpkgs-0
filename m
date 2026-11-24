From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pffft: 1.3.0 -> 1.3.1
Date: Tue, 24 Nov 2026 07:16:39 +0000
Message-ID: <591990.c7124812526@nixpkgs.nixlore.dev>
In-Reply-To: <591990@nixpkgs.nixlore.dev>
References: <591990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591990#issuecomment-7124812526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591990`
Commit: [`3b1aaf24668ea3d0b7b6766d782015112bd2ba3d`](https://github.com/NixOS/nixpkgs/commit/3b1aaf24668ea3d0b7b6766d782015112bd2ba3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b1aaf24668ea3d0b7b6766d782015112bd2ba3d..pull/591990/head))
Merge: [`6a836376e1f1ec77b6d2ea7fb398e22e8dba1c24`](https://github.com/NixOS/nixpkgs/commit/6a836376e1f1ec77b6d2ea7fb398e22e8dba1c24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45345895801/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv657x3q7y5v7whf8fha4xw5za9jn7qa-pffft-1.3.1 \
  /nix/store/dvs8qgf6ds7xwkwrxy7llmvr6w4ak98v-hobbits-0.55.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/280g2h50nbcn5m9g5yrxs37djn5dkj3i-hobbits-0.55.0 \
  /nix/store/vph2pxis17hv4v4hwgjwhy5hfh5k3piw-pffft-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5pfqwsywwkqxw96cwyg5s0r7xcazi8nc-pffft-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pffft
- hobbits

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pffft
- hobbits

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hobbits

  :white_check_mark: 1 package built:

- pffft
