From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.59.0 -> 0.61.0
Date: Thu, 12 Nov 2026 15:46:19 +0000
Message-ID: <587160.c6828328490@nixpkgs.nixlore.dev>
In-Reply-To: <587160@nixpkgs.nixlore.dev>
References: <587160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587160#issuecomment-6828328490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587160`
Commit: [`dd9f2e7638b9e90d75edf2f8f72ec8aec332a496`](https://github.com/NixOS/nixpkgs/commit/dd9f2e7638b9e90d75edf2f8f72ec8aec332a496) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd9f2e7638b9e90d75edf2f8f72ec8aec332a496..pull/587160/head))
Merge: [`8810a983c7ccbe68807e1bf8b0f234a38e3a84b8`](https://github.com/NixOS/nixpkgs/commit/8810a983c7ccbe68807e1bf8b0f234a38e3a84b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43246561439/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3dbkwxc3cmn1cfbjwhchd7qifgk40l9-gitoxide-0.61.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bgk5bxhwwyz9vwki75zn6ry6m672jiqx-gitoxide-0.61.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apipzscrgvxgvy946sipc3m8n1m33s2i-gitoxide-0.61.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitoxide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitoxide

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitoxide
