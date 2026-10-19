From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: 20261001 -> 20261014
Date: Mon, 19 Oct 2026 11:59:08 +0000
Message-ID: <575572.c6266675137@nixpkgs.nixlore.dev>
In-Reply-To: <575572@nixpkgs.nixlore.dev>
References: <575572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575572#issuecomment-6266675137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575572`
Commit: [`1263af506f1dd7ede3a9a432f42ab948bae16847`](https://github.com/NixOS/nixpkgs/commit/1263af506f1dd7ede3a9a432f42ab948bae16847) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1263af506f1dd7ede3a9a432f42ab948bae16847..pull/575572/head))
Merge: [`48c95d7336f0d5bf10712eb9620d656f9853ed23`](https://github.com/NixOS/nixpkgs/commit/48c95d7336f0d5bf10712eb9620d656f9853ed23)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39247396412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kn0pn07sc79vp5743is0q1w31vzn4kyz-signalbackup-tools-20261014
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2qmif4r9hcxr4zl3jb0nmy43liah9l2-signalbackup-tools-20261014
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17hp50f53l6g5447wpjrkjbm2czadp0n-signalbackup-tools-20261014
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- signalbackup-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- signalbackup-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- signalbackup-tools
