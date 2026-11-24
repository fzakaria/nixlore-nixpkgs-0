From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-disk-usage: 0.24.0 -> 0.24.1
Date: Tue, 24 Nov 2026 07:49:56 +0000
Message-ID: <591821.c7125420330@nixpkgs.nixlore.dev>
In-Reply-To: <591821@nixpkgs.nixlore.dev>
References: <591821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591821#issuecomment-7125420330
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591821`
Commit: [`1f349f1096ad14db0f0c1778b6f905a49b9365db`](https://github.com/NixOS/nixpkgs/commit/1f349f1096ad14db0f0c1778b6f905a49b9365db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f349f1096ad14db0f0c1778b6f905a49b9365db..pull/591821/head))
Merge: [`c32b18acd72cda0266dd142dd78cede456e68bf9`](https://github.com/NixOS/nixpkgs/commit/c32b18acd72cda0266dd142dd78cede456e68bf9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45349858296/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0192kh4sfr8xincdai8jr1ha3qrnjni-parallel-disk-usage-0.24.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhx8cjrjfg9zxsa322g7iss5lchmz1v1-parallel-disk-usage-0.24.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/220qcsmbv5am5z6kqxwq8dadhiq138fp-parallel-disk-usage-0.24.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parallel-disk-usage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parallel-disk-usage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- parallel-disk-usage
