From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.32.5 -> 1.32.6
Date: Mon, 19 Oct 2026 11:23:42 +0000
Message-ID: <575685.c6266060666@nixpkgs.nixlore.dev>
In-Reply-To: <575685@nixpkgs.nixlore.dev>
References: <575685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575685#issuecomment-6266060666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575685`
Commit: [`010208d9b42910034231f4b43c3e274dced33410`](https://github.com/NixOS/nixpkgs/commit/010208d9b42910034231f4b43c3e274dced33410) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/010208d9b42910034231f4b43c3e274dced33410..pull/575685/head))
Merge: [`1d0682b28252d1291517f9ff04c2db55d933dea2`](https://github.com/NixOS/nixpkgs/commit/1d0682b28252d1291517f9ff04c2db55d933dea2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39243625372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8arvijfn1x671nq196l8cfjq1ygyfja-bootdev-cli-1.32.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4x9bm71z6qnbmvhfwj4kkp07bs7d82l-bootdev-cli-1.32.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz6wxzjjybb8yhia2y5nylak54vyrm0q-bootdev-cli-1.32.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bootdev-cli
