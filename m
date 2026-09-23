From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.4 -> 1.3.5
Date: Wed, 23 Sep 2026 22:08:19 +0000
Message-ID: <565920.c5803768029@nixpkgs.nixlore.dev>
In-Reply-To: <565920@nixpkgs.nixlore.dev>
References: <565920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565920#issuecomment-5803768029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565920`
Commit: [`a3a0e8bfbd5d889e38fe0b664af430f1b115bbc1`](https://github.com/NixOS/nixpkgs/commit/a3a0e8bfbd5d889e38fe0b664af430f1b115bbc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3a0e8bfbd5d889e38fe0b664af430f1b115bbc1..pull/565920/head))
Merge: [`efb422eeabb984cf9f4072c224147310d9d1010a`](https://github.com/NixOS/nixpkgs/commit/efb422eeabb984cf9f4072c224147310d9d1010a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/35925334020/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6f9rmqxykgir5p05qvrwvhwsz81gc6y-ssh-vault-1.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlfqs7zjkmfvg49n15yd91a51696wcy8-ssh-vault-1.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58v3zwzy1aljivpjbyprbcynz4l1r6l8-ssh-vault-1.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ssh-vault
