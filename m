From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 23 Oct 2026 21:52:38 +0000
Message-ID: <501543.c6375484980@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#issuecomment-6375484980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 501543`
Commit: [`c071100f9f5bba88801a910feedea883c4732551`](https://github.com/NixOS/nixpkgs/commit/c071100f9f5bba88801a910feedea883c4732551) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c071100f9f5bba88801a910feedea883c4732551..pull/501543/head))
Merge: [`c93f40f70062d78156ebe46d6f2996942ba116c9`](https://github.com/NixOS/nixpkgs/commit/c93f40f70062d78156ebe46d6f2996942ba116c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40028979848/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1894kzpna0h0zk21svwh3d87wazimk1-neuswc-0-unstable-2026-10-02 \
  /nix/store/0jzcn9cyyy9wigiynbgnv4d21x7mdfa6-neuwld-0-unstable-2026-08-13 \
  /nix/store/j0nvysayip9dfhb971j5w55x89g9j7jz-hevel-0-unstable-2026-05-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dl88bi9xbxrjp6q75s7n49rxxxgh3w5j-hevel-0-unstable-2026-05-07 \
  /nix/store/28v10vy45jkv79xg2x6m98dhlj4jm3q7-neuswc-0-unstable-2026-10-02 \
  /nix/store/nx5v0nqpy51a0zdjdh4i9alzgg624nkp-neuwld-0-unstable-2026-08-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyvn1nw7f1rm0z0jx2pih42njdznf0l2-neuwld-0-unstable-2026-08-13
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- hevel
- neuwld
- neuswc

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- hevel
- neuwld
- neuswc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- neuwld
