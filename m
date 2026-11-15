From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.63.2 -> 0.64.0
Date: Sun, 15 Nov 2026 00:08:43 +0000
Message-ID: <588213.c6886362059@nixpkgs.nixlore.dev>
In-Reply-To: <588213@nixpkgs.nixlore.dev>
References: <588213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588213#issuecomment-6886362059
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588213`
Commit: [`0f75f991dadf8f1ec7f66b83f3e8deda9fb738dd`](https://github.com/NixOS/nixpkgs/commit/0f75f991dadf8f1ec7f66b83f3e8deda9fb738dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f75f991dadf8f1ec7f66b83f3e8deda9fb738dd..pull/588213/head))
Merge: [`4b52ec6f2ec41dac7feebb42df1c26ba8c421b2e`](https://github.com/NixOS/nixpkgs/commit/4b52ec6f2ec41dac7feebb42df1c26ba8c421b2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43654399546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6ncjzwkyhr32331mqgc0qj4whp1z1h6-proto-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8w9n6gf4l6hgkxp1hab061rbpc79hgcb-proto-0.64.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5cgc30w645v902lbxsl3afh2x9ma32h-proto-0.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proto
