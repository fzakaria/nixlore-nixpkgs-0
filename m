From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: 0.141.0 -> 0.145.0
Date: Sat, 07 Nov 2026 11:20:57 +0000
Message-ID: <565996.c6706160357@nixpkgs.nixlore.dev>
In-Reply-To: <565996@nixpkgs.nixlore.dev>
References: <565996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565996#issuecomment-6706160357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107112057.E4aG4W_HWWMkxTVtAaJ753U4RbvkWeOFPtGipXS2wVA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 565996`
Commit: [`0480ce7e9316e189499327c7fafaa9006450908d`](https://github.com/NixOS/nixpkgs/commit/0480ce7e9316e189499327c7fafaa9006450908d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0480ce7e9316e189499327c7fafaa9006450908d..pull/565996/head))
Merge: [`ddc8a2760186598a0fcd40f160db97469d8ed697`](https://github.com/NixOS/nixpkgs/commit/ddc8a2760186598a0fcd40f160db97469d8ed697)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42367227013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n73bvg24qsp30x0b1l33i3grs6fw1cdx-jabref-6.0-alpha.6 \
  /nix/store/jk3k2m9whsn864c1sj6r4jh3njhcfqkf-jbang-0.143.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/badyrd6ynfz4jj4fa1b5b5sfwc68c6mw-jbang-0.143.0 \
  /nix/store/5ipnp1gwb6f03h9a0r2d16hwyd8j6g5c-jabref-6.0-alpha.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s04nip7ql35qa5i7lck7cniqr4gndfs-jbang-0.143.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jbang
- jabref

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jbang
- jabref

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jbang
