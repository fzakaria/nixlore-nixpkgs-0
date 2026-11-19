From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: 1.12.1 -> 1.13.1
Date: Thu, 19 Nov 2026 00:10:38 +0000
Message-ID: <589939.c6995469354@nixpkgs.nixlore.dev>
In-Reply-To: <589939@nixpkgs.nixlore.dev>
References: <589939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589939#issuecomment-6995469354
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589939`
Commit: [`f02afab880755257afeaf891da91a2b4b258214a`](https://github.com/NixOS/nixpkgs/commit/f02afab880755257afeaf891da91a2b4b258214a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f02afab880755257afeaf891da91a2b4b258214a..pull/589939/head))
Merge: [`fea21f964581c0ad4a532555364414a230b1ccc1`](https://github.com/NixOS/nixpkgs/commit/fea21f964581c0ad4a532555364414a230b1ccc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44424557389/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk7kirb3msv5bdmrxaqbnq2az1wf6c8a-node_exporter-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwrlx53wc8d6naar5n1b92ydyps9l5di-node_exporter-1.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9l51788dk0sb3a0iqyfx2d3imga7ipkv-node_exporter-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-node-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-node-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-node-exporter
