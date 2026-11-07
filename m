From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshified: 1.2.8 -> 1.2.9
Date: Sat, 07 Nov 2026 08:38:24 +0000
Message-ID: <584134.c6704587937@nixpkgs.nixlore.dev>
In-Reply-To: <584134@nixpkgs.nixlore.dev>
References: <584134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584134#issuecomment-6704587937
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584134`
Commit: [`22913b2d05b6dce899847800b229f6329dda7fdc`](https://github.com/NixOS/nixpkgs/commit/22913b2d05b6dce899847800b229f6329dda7fdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22913b2d05b6dce899847800b229f6329dda7fdc..pull/584134/head))
Merge: [`3eb233f21eef10321baf09b594cbc66e4111ed30`](https://github.com/NixOS/nixpkgs/commit/3eb233f21eef10321baf09b594cbc66e4111ed30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42355674099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/as8y3vqdz2l1l67b85qgqgbpvvirlsfz-sshified-1.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qyd530jyhjna4rg609g35fsw5xjbm14-sshified-1.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w841af5v7w4w128pfknn907qcxjyi792-sshified-1.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sshified

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sshified

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sshified
