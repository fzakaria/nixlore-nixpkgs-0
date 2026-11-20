From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Fri, 20 Nov 2026 18:54:07 +0000
Message-ID: <576868.c7047974507@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-7047974507
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576868`
Commit: [`69f713bc1f9fa420a8a3de2942e5d608e8cc4d20`](https://github.com/NixOS/nixpkgs/commit/69f713bc1f9fa420a8a3de2942e5d608e8cc4d20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69f713bc1f9fa420a8a3de2942e5d608e8cc4d20..pull/576868/head))
Merge: [`6db7e7ad14779053f8cde2be89266826d05ee439`](https://github.com/NixOS/nixpkgs/commit/6db7e7ad14779053f8cde2be89266826d05ee439)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/44784224215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/ib4xc3diqgjbdyhq32qiphm61ds7cdm8-siyuan-3.8.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/qljs7nhnfm1dp8d329p2pi53ixgr81lc-siyuan-3.8.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/fbdy2kn9qjzzx2qr7xgmcfxyacyl82i9-siyuan-3.8.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- siyuan
