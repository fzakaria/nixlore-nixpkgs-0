From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: 1.3.4 -> 1.3.7
Date: Fri, 23 Oct 2026 00:02:51 +0000
Message-ID: <561471.c6354056383@nixpkgs.nixlore.dev>
In-Reply-To: <561471@nixpkgs.nixlore.dev>
References: <561471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561471#issuecomment-6354056383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561471`
Commit: [`3f68d4b9c00891d7ac423a9ea986ed40bac09e0e`](https://github.com/NixOS/nixpkgs/commit/3f68d4b9c00891d7ac423a9ea986ed40bac09e0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f68d4b9c00891d7ac423a9ea986ed40bac09e0e..pull/561471/head))
Merge: [`a839a4841a00af5ede080250b4b4f57543803f85`](https://github.com/NixOS/nixpkgs/commit/a839a4841a00af5ede080250b4b4f57543803f85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39873812513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9kpghk5qnwbzfwj78arn2dga7ah0f53i-comigo-1.3.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axnsinfsjhg4akk72bgjcp8brqval5m3-comigo-1.3.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha8fi6vl8f80yqk8a8v1rs349mhv7dn5-comigo-1.3.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comigo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comigo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- comigo
