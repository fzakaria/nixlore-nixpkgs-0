From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: 1.32 -> 1.33
Date: Mon, 19 Oct 2026 10:53:10 +0000
Message-ID: <575761.c6265533592@nixpkgs.nixlore.dev>
In-Reply-To: <575761@nixpkgs.nixlore.dev>
References: <575761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575761#issuecomment-6265533592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575761`
Commit: [`13bbd7929b4df7b23b333d1d9f90ed1e1718478a`](https://github.com/NixOS/nixpkgs/commit/13bbd7929b4df7b23b333d1d9f90ed1e1718478a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13bbd7929b4df7b23b333d1d9f90ed1e1718478a..pull/575761/head))
Merge: [`04387d497eee0b73f008a349ec2de99273740929`](https://github.com/NixOS/nixpkgs/commit/04387d497eee0b73f008a349ec2de99273740929)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39240088597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27qrh9p0fpgmrzaaf43nj9fvjm6v5c8n-sticky-1.33
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kihawv6gf1wig3jnqqscsrb671dzy3qa-sticky-1.33
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sticky

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sticky

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
