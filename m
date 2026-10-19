From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stasis: 1.6.3 -> 1.7.0
Date: Mon, 19 Oct 2026 03:58:59 +0000
Message-ID: <575789.c6259334199@nixpkgs.nixlore.dev>
In-Reply-To: <575789@nixpkgs.nixlore.dev>
References: <575789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575789#issuecomment-6259334199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575789`
Commit: [`14cc16277dabfe55efc3136833c1adac6f027f02`](https://github.com/NixOS/nixpkgs/commit/14cc16277dabfe55efc3136833c1adac6f027f02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14cc16277dabfe55efc3136833c1adac6f027f02..pull/575789/head))
Merge: [`95ff3add6988216bef400ba70b021836ad2b58f0`](https://github.com/NixOS/nixpkgs/commit/95ff3add6988216bef400ba70b021836ad2b58f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39196788877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x43nj6f8llc1slb793hc5xbd71fjwxsp-stasis-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4c7cqwcs138kjhj6lilkj0qi1zchisj-stasis-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stasis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stasis

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
