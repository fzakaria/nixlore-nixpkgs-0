From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcore-cli: 1.6.9 -> 1.6.10
Date: Fri, 20 Nov 2026 20:36:03 +0000
Message-ID: <590914.c7050019601@nixpkgs.nixlore.dev>
In-Reply-To: <590914@nixpkgs.nixlore.dev>
References: <590914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590914#issuecomment-7050019601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590914`
Commit: [`ddd4f56d43c41bca4be4a923702f71b43bf64430`](https://github.com/NixOS/nixpkgs/commit/ddd4f56d43c41bca4be4a923702f71b43bf64430) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddd4f56d43c41bca4be4a923702f71b43bf64430..pull/590914/head))
Merge: [`4f1d7e3aa9d3ecaf34f7c72fb124e28f709c09f0`](https://github.com/NixOS/nixpkgs/commit/4f1d7e3aa9d3ecaf34f7c72fb124e28f709c09f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811309606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shihy6xjr2xkx6i5in9l2cjri6f040hg-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/3ab55wx14k6a54kv6qql6x6dqpyb8ksf-python3.14-meshcore-cli-1.6.10 \
  /nix/store/81zaj575iv2gkyql3kw8rzk6lhzyysgj-python3.13-meshcore-cli-1.6.10 \
  /nix/store/rq7na9ybykm2nvvm58z7a52zggrqzdln-python3.14-meshcore-cli-1.6.10 \
  /nix/store/vvc7fzi6ln4hiwxwgan5kkzkxmipdfl6-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/8km5avwhqcyqj5pwwxwdl93b332a1nk6-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/b110rscdm0l73r8gs597b4q62n8i87vq-python3.14-meshcore-dev-meshcore-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r52xz2089riw5g328m97aa9dd119n8fp-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/ldy4jyr752n6k775aw051gkmfyz257bq-python3.13-meshcore-cli-1.6.10 \
  /nix/store/52z0jndydm9jnbcc92khjpfyby9i48a1-python3.14-meshcore-cli-1.6.10 \
  /nix/store/zps36z69x4gqsp89dbf1hpckzbxdfgn9-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/k93pyg9bdzpzsvdqybs52ra211finlwn-python3.14-meshcore-cli-1.6.10 \
  /nix/store/m1c8l02k0mnacyrj9a4d06g4vg4011d5-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/39jibm6v0psg67zi5na8xba5phnxscn5-python3.14-meshcore-dev-meshcore-3.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ll562w9azwb6ihgnc4y9kk0pr4hv216c-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/ygr5qmxqlgr0n7pg9s2dbimhkzsajp88-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/rk4iznz4b9hxb67njm4zfy1f7hv7p7az-python3.13-meshcore-cli-1.6.10 \
  /nix/store/75wy3if281f4zq4k6731zh40vcr4hdv5-python3.14-meshcore-cli-1.6.10 \
  /nix/store/j7hl4yhy4ai4h0bh6kh0dgflz73s5x1b-python3.14-meshcore-cli-1.6.10 \
  /nix/store/92j6z944dpbwj0knn1dq1cqwcyirbllk-python3.14-meshcore-cli-1.6.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- meshcore-cli
- python314Packages.meshcore-cli
- python313Packages.meshcore-cli
- home-assistant-custom-components.meshcore

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.meshcore-cli
- meshcore-cli
- home-assistant-custom-components.meshcore
- python314Packages.meshcore-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- meshcore-cli
- python313Packages.meshcore-cli
- python314Packages.meshcore-cli
