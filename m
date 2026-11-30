From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 2.6.5 -> 2.6.7
Date: Mon, 30 Nov 2026 09:44:41 +0000
Message-ID: <595408.c7274625967@nixpkgs.nixlore.dev>
In-Reply-To: <595408@nixpkgs.nixlore.dev>
References: <595408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595408#issuecomment-7274625967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595408`
Commit: [`ba198e6b7ad845f368176a6c7d046446402bde51`](https://github.com/NixOS/nixpkgs/commit/ba198e6b7ad845f368176a6c7d046446402bde51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba198e6b7ad845f368176a6c7d046446402bde51..pull/595408/head))
Merge: [`fcf7fc9c21a7807bfdb3ba92215ed1b855914029`](https://github.com/NixOS/nixpkgs/commit/fcf7fc9c21a7807bfdb3ba92215ed1b855914029)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46385810234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5da5fnlgrl462bf47wf3d6bk6is3jlim-moon-2.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns7r06cms9fdhbqgsa6s8kgrwmi885gl-moon-2.6.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gss9k1vyq506v6akg18y4bzax9zv4z2f-moon-2.6.7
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
