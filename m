From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.96.3 -> 0.97.0
Date: Wed, 11 Nov 2026 13:26:53 +0000
Message-ID: <585407.c6797076226@nixpkgs.nixlore.dev>
In-Reply-To: <585407@nixpkgs.nixlore.dev>
References: <585407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585407#issuecomment-6797076226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585407`
Commit: [`2cd527976848f04657f9822d06ddf43d3511547b`](https://github.com/NixOS/nixpkgs/commit/2cd527976848f04657f9822d06ddf43d3511547b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cd527976848f04657f9822d06ddf43d3511547b..pull/585407/head))
Merge: [`ac9a48106268d0f207d046f13086f3e814e5f62f`](https://github.com/NixOS/nixpkgs/commit/ac9a48106268d0f207d046f13086f3e814e5f62f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43028050820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldlhvar5kfqy1qrc5ba1w5ii2j7d8jdp-quakespasm-0.97.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0jz0983ach9x7h0c8m5p3gx222x37w5-quakespasm-0.97.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgcjwkm0k78c620ivmmj2rzc0lzibgi9-quakespasm-0.97.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quakespasm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quakespasm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- quakespasm
