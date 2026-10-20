From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grist-core: 1.7.20 -> 1.7.21
Date: Tue, 20 Oct 2026 02:36:39 +0000
Message-ID: <575140.c6282024222@nixpkgs.nixlore.dev>
In-Reply-To: <575140@nixpkgs.nixlore.dev>
References: <575140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575140#issuecomment-6282024222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575140`
Commit: [`7c0d6cc68652c68ba7cb20b911c5c48465bf956b`](https://github.com/NixOS/nixpkgs/commit/7c0d6cc68652c68ba7cb20b911c5c48465bf956b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c0d6cc68652c68ba7cb20b911c5c48465bf956b..pull/575140/head))
Merge: [`cc5584ca4b5b40246d9e52d8c5332d82cb451a19`](https://github.com/NixOS/nixpkgs/commit/cc5584ca4b5b40246d9e52d8c5332d82cb451a19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39359096975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nnkl77qwfs0x4n92rk2wqpf9r65dyq6-grist-core-1.7.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yk7sgljd6vsd1is76gh3piwkjilc18jz-grist-core-1.7.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grist-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grist-core

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
