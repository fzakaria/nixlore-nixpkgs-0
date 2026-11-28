From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 2.27.0 -> 3.0.0
Date: Sat, 28 Nov 2026 09:34:12 +0000
Message-ID: <594502.c7237324851@nixpkgs.nixlore.dev>
In-Reply-To: <594502@nixpkgs.nixlore.dev>
References: <594502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594502#issuecomment-7237324851
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594502`
Commit: [`d64b095fded25305cac20c9cd7ec7ee33363116e`](https://github.com/NixOS/nixpkgs/commit/d64b095fded25305cac20c9cd7ec7ee33363116e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d64b095fded25305cac20c9cd7ec7ee33363116e..pull/594502/head))
Merge: [`4a8e3216f0c25e0722cb9756fbda6979ccedf57c`](https://github.com/NixOS/nixpkgs/commit/4a8e3216f0c25e0722cb9756fbda6979ccedf57c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46130779602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1c3bssdm5haw6q4pazmikl9rfip3fzhv-chroma-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqydbnjlzand0i1jg6xbszfrdhjnqb16-chroma-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnzw6hicphlp8nwbg3kwhh29lyqvp5q3-chroma-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chroma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chroma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chroma
