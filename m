From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.64.0 -> 0.66.0
Date: Tue, 03 Nov 2026 08:41:25 +0000
Message-ID: <581682.c6599139721@nixpkgs.nixlore.dev>
In-Reply-To: <581682@nixpkgs.nixlore.dev>
References: <581682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581682#issuecomment-6599139721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581682`
Commit: [`a6bf2c35b02341b863314cd6079386dcf78deffe`](https://github.com/NixOS/nixpkgs/commit/a6bf2c35b02341b863314cd6079386dcf78deffe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6bf2c35b02341b863314cd6079386dcf78deffe..pull/581682/head))
Merge: [`c6d305225cc0076d268b592caceaa05ff53835f8`](https://github.com/NixOS/nixpkgs/commit/c6d305225cc0076d268b592caceaa05ff53835f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41603914192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi69mjwpyq0zlgapgnrf0b0s51fxnnyq-gemini-cli-bin-0.66.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpfnh67kivg3gammahqs3pi1zjg7zdvp-gemini-cli-bin-0.66.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agmszr1rnsskl14dxmrp8ay9xw0lkgzb-gemini-cli-bin-0.66.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gemini-cli-bin
