From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupp: init at 0-unstable-2026-07-17
Date: Tue, 20 Oct 2026 22:27:40 +0000
Message-ID: <481453.c6303178931@nixpkgs.nixlore.dev>
In-Reply-To: <481453@nixpkgs.nixlore.dev>
References: <481453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481453#issuecomment-6303178931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 481453`
Commit: [`6b900bf3d8aca250681ff57f5704a53e9e027b7f`](https://github.com/NixOS/nixpkgs/commit/6b900bf3d8aca250681ff57f5704a53e9e027b7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b900bf3d8aca250681ff57f5704a53e9e027b7f..pull/481453/head))
Merge: [`814925baac71675d3d7711b1ea69bc1f7ec119a3`](https://github.com/NixOS/nixpkgs/commit/814925baac71675d3d7711b1ea69bc1f7ec119a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39506387638/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6br40vq1pczfzb5jriz9gl2slcfpymd4-cupp-0-unstable-2026-07-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vg77hyamscjwngrjg03mxpjzvrmyxrf-cupp-0-unstable-2026-07-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64qgrigbvcvm8kg4vr70xvq5sibp9jx4-cupp-0-unstable-2026-07-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cupp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cupp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cupp
