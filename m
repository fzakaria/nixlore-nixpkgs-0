From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picgo: 3.0.2 -> 3.0.3
Date: Mon, 19 Oct 2026 11:43:16 +0000
Message-ID: <575617.c6266398967@nixpkgs.nixlore.dev>
In-Reply-To: <575617@nixpkgs.nixlore.dev>
References: <575617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575617#issuecomment-6266398967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575617`
Commit: [`cc0215c600afbe70bcbe15234dfa78d6b654a697`](https://github.com/NixOS/nixpkgs/commit/cc0215c600afbe70bcbe15234dfa78d6b654a697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc0215c600afbe70bcbe15234dfa78d6b654a697..pull/575617/head))
Merge: [`dcd4e8dc0580758642727baf3dbbf0864b99bd19`](https://github.com/NixOS/nixpkgs/commit/dcd4e8dc0580758642727baf3dbbf0864b99bd19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39245965171/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fr2bgh0k53cdw0vkblcw0a8dik5s1057-picgo-3.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cw4v348n9rsm13hqr2h0glk103fa6hgy-picgo-3.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picgo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- picgo

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
