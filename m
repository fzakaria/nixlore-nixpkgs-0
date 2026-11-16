From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grav_2: 2.2.22 -> 2.2.29
Date: Mon, 16 Nov 2026 23:02:39 +0000
Message-ID: <588913.c6932004345@nixpkgs.nixlore.dev>
In-Reply-To: <588913@nixpkgs.nixlore.dev>
References: <588913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588913#issuecomment-6932004345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588913`
Commit: [`f14fdbf233bba8c10bb1c0ad9541a1f146e790fc`](https://github.com/NixOS/nixpkgs/commit/f14fdbf233bba8c10bb1c0ad9541a1f146e790fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f14fdbf233bba8c10bb1c0ad9541a1f146e790fc..pull/588913/head))
Merge: [`d97058716cc27e90e4610f5706b1d7047a191bed`](https://github.com/NixOS/nixpkgs/commit/d97058716cc27e90e4610f5706b1d7047a191bed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43973400109/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp6chnplssh7n9bvrj4by1ww6dif6b28-grav-2.2.29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr27f5zkd2q754m4c5cy843b7bprza2j-grav-2.2.29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzbs85pyjyklcri6l2c57pq9g4p5mjx0-grav-2.2.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grav_2
