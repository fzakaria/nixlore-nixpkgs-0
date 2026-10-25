From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.5.0 -> 5.6.3
Date: Sun, 25 Oct 2026 09:54:15 +0000
Message-ID: <577735.c6396186907@nixpkgs.nixlore.dev>
In-Reply-To: <577735@nixpkgs.nixlore.dev>
References: <577735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577735#issuecomment-6396186907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577735`
Commit: [`ff4f850d027910254dd37d54c00b6db5e82edec8`](https://github.com/NixOS/nixpkgs/commit/ff4f850d027910254dd37d54c00b6db5e82edec8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff4f850d027910254dd37d54c00b6db5e82edec8..pull/577735/head))
Merge: [`508c4b147ba55dcc79985dea3936ab880f12942b`](https://github.com/NixOS/nixpkgs/commit/508c4b147ba55dcc79985dea3936ab880f12942b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40181951295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sh4inxwa2hl41zmd200qj268w5w92cph-davis-5.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6q3fr1zh81rdk81sr00c1xlcjzx0a6ax-davis-5.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmkc34wiba4czaj2pygpyhfjaw5qgliq-davis-5.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- davis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- davis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- davis
