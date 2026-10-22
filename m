From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_2_0: 2.0.0 -> 2.0.7
Date: Thu, 22 Oct 2026 09:05:31 +0000
Message-ID: <565804.c6336995719@nixpkgs.nixlore.dev>
In-Reply-To: <565804@nixpkgs.nixlore.dev>
References: <565804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565804#issuecomment-6336995719
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565804`
Commit: [`59d890fbb9ba43d6191725dddab72669d389262f`](https://github.com/NixOS/nixpkgs/commit/59d890fbb9ba43d6191725dddab72669d389262f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59d890fbb9ba43d6191725dddab72669d389262f..pull/565804/head))
Merge: [`269c37e8ef22c3dc8e3ead07531874e481cb0320`](https://github.com/NixOS/nixpkgs/commit/269c37e8ef22c3dc8e3ead07531874e481cb0320)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39750979048/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m54dx6avxydbl9d17lwzrl4mvzh47ppm-nomad-2.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46srsgg4scxzm3jk0wrki80p78fb9vp2-nomad-2.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b51yscpv3h47yi0kdlb311hpg2bxjmlc-nomad-2.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nomad_2_0

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nomad_2_0

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nomad_2_0
