From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: 1.30.1 -> 1.32.0
Date: Fri, 30 Oct 2026 15:40:40 +0000
Message-ID: <574792.c6526810289@nixpkgs.nixlore.dev>
In-Reply-To: <574792@nixpkgs.nixlore.dev>
References: <574792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574792#issuecomment-6526810289
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574792`
Commit: [`0a942c30cd3a16ca1ee2a4c7c08a8a66a8aa14c8`](https://github.com/NixOS/nixpkgs/commit/0a942c30cd3a16ca1ee2a4c7c08a8a66a8aa14c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a942c30cd3a16ca1ee2a4c7c08a8a66a8aa14c8..pull/574792/head))
Merge: [`0a219cd115ec7f2b725a2e1adefc42aac9b99041`](https://github.com/NixOS/nixpkgs/commit/0a219cd115ec7f2b725a2e1adefc42aac9b99041)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41081798970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3igkv09szfg079bhwrwv20jvvis246p-sysdig-cli-scanner-1.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i9ibsdihqyns34zjbzq26dp363xqk7zr-sysdig-cli-scanner-1.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4kb0jczc3gg7b4h90dqj92ygm7n19hd-sysdig-cli-scanner-1.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sysdig-cli-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sysdig-cli-scanner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sysdig-cli-scanner
