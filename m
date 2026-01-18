From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 362 -> 364
Date: Sun, 18 Jan 2026 00:23:13 +0000
Message-ID: <480626.c3764522043@nixpkgs.nixlore.dev>
In-Reply-To: <480626@nixpkgs.nixlore.dev>
References: <480626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480626#issuecomment-3764522043
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480626`
Commit: [`69345b30d2b796efc79c64e5bd9ee79aa9440e66`](https://github.com/NixOS/nixpkgs/commit/69345b30d2b796efc79c64e5bd9ee79aa9440e66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69345b30d2b796efc79c64e5bd9ee79aa9440e66..pull/480626/head))
Merge: [`26120d272536d7f425ad58d54e88195e34ecd057`](https://github.com/NixOS/nixpkgs/commit/26120d272536d7f425ad58d54e88195e34ecd057)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21102909551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/753xdv0j09iq7nysa7c17vcwlpd819lh-gogh-364
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pxb4c64ysal10dgmp8n68k19n8cw6s0-gogh-364
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwr9dnw5z8f83cmfwh7mbjkdjr6z9spw-gogh-364
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480626-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jm2jb9igr68jindcxaf076mjqxyq992m-gogh-364
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
