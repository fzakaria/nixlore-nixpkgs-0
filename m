From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob-nvim: 4.2.0 -> 4.3.0
Date: Tue, 03 Nov 2026 11:06:55 +0000
Message-ID: <581168.c6602179473@nixpkgs.nixlore.dev>
In-Reply-To: <581168@nixpkgs.nixlore.dev>
References: <581168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581168#issuecomment-6602179473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581168`
Commit: [`5711dd871dd52234db8012df814d206c5828c7e3`](https://github.com/NixOS/nixpkgs/commit/5711dd871dd52234db8012df814d206c5828c7e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5711dd871dd52234db8012df814d206c5828c7e3..pull/581168/head))
Merge: [`b09e1de2e44cd2c99654feb8231e78615bcd52a2`](https://github.com/NixOS/nixpkgs/commit/b09e1de2e44cd2c99654feb8231e78615bcd52a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41622650740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wfcwlg6371vi7wfg5irprkwvmbszwnp-bob-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6w8pxs03m6j8zy59bss9l4yhclwqcmgp-bob-4.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cra5pr9rz4nm4cby4rn5bykv5vcw3r49-bob-4.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bob-nvim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bob-nvim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bob-nvim
