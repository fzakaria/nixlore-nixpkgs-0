From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: 1.0.37.0 -> 1.0.39.0
Date: Fri, 30 Oct 2026 18:51:01 +0000
Message-ID: <564632.c6530952696@nixpkgs.nixlore.dev>
In-Reply-To: <564632@nixpkgs.nixlore.dev>
References: <564632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564632#issuecomment-6530952696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 564632`
Commit: [`5f04d7d05d945a4da54685f5dbf0ec3e2bd23928`](https://github.com/NixOS/nixpkgs/commit/5f04d7d05d945a4da54685f5dbf0ec3e2bd23928) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f04d7d05d945a4da54685f5dbf0ec3e2bd23928..pull/564632/head))
Merge: [`5365eeec4dedcf910ee137a5061364d452f020e4`](https://github.com/NixOS/nixpkgs/commit/5365eeec4dedcf910ee137a5061364d452f020e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41109555204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg3lmr10z5kkpiy0s7aph26gcd3w7bmj-immichframe-1.0.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smsv7mp654dgcxcpczk75hzfg6cxmx00-immichframe-1.0.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- immichframe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- immichframe

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- immichframe
