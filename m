From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.61.1 -> 0.62.0
Date: Mon, 30 Nov 2026 23:21:34 +0000
Message-ID: <595576.c7295023837@nixpkgs.nixlore.dev>
In-Reply-To: <595576@nixpkgs.nixlore.dev>
References: <595576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595576#issuecomment-7295023837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595576`
Commit: [`bae004203e1cd0f11e6904be8caa5cf57c9ec27a`](https://github.com/NixOS/nixpkgs/commit/bae004203e1cd0f11e6904be8caa5cf57c9ec27a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bae004203e1cd0f11e6904be8caa5cf57c9ec27a..pull/595576/head))
Merge: [`5b511916f5a958c6243bdf02f97946baba908ce9`](https://github.com/NixOS/nixpkgs/commit/5b511916f5a958c6243bdf02f97946baba908ce9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46529474461/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mc8i20chms32zrd4kwzg2a2s19rivf59-relay-0.62.0 \
  /nix/store/4zg9lsl5kh03ynv3m9kwdf82z6lcr5lm-relay-0.62.0 \
  /nix/store/qa9njhxd5l7bi53m67ka2935amri087m-relay-0.62.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbs8184ywgs6aa4cnirsyw6wjqyw3bqc-relay-0.62.0 \
  /nix/store/rngj0ly2ipfdrg71caslgbnjwfkxyza8-relay-0.62.0 \
  /nix/store/0mf3k5py84xy6jsf64lav2wsw59hnqw8-relay-0.62.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33irirz71miyw9ylzfvg9hf6zh4pswpd-relay-0.62.0 \
  /nix/store/zym3l8wqvhqxf5x32k167vigd1hg12i9-relay-0.62.0 \
  /nix/store/v5hgl5hjxx0a39nrwbacm847nz6f7lxj-relay-0.62.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- php84Extensions.relay

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- phpExtensions.relay (php85Extensions.relay)
- php83Extensions.relay
- php84Extensions.relay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
