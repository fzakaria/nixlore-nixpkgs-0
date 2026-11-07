From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 2.6.4 -> 2.6.5
Date: Sat, 07 Nov 2026 08:21:40 +0000
Message-ID: <584201.c6704431667@nixpkgs.nixlore.dev>
In-Reply-To: <584201@nixpkgs.nixlore.dev>
References: <584201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584201#issuecomment-6704431667
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584201`
Commit: [`84cd62bdff042e54cb169643ab34838997f42158`](https://github.com/NixOS/nixpkgs/commit/84cd62bdff042e54cb169643ab34838997f42158) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84cd62bdff042e54cb169643ab34838997f42158..pull/584201/head))
Merge: [`c88ed1242687deb381bc66d880496284917ab9e8`](https://github.com/NixOS/nixpkgs/commit/c88ed1242687deb381bc66d880496284917ab9e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42352896714/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5k48mnn56bq7iqadpf96qp8bwfnywy6n-moon-2.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qc12c93h68v9s01i1f2wzkyhcbbsdzph-moon-2.6.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7z43s64r3rvkjkl8r30c27kiw78jqxkq-moon-2.6.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- moon
