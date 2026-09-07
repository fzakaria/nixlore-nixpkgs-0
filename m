From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 14.0.0 -> 15.0.0
Date: Mon, 07 Sep 2026 16:16:38 +0000
Message-ID: <560885.c5573307130@nixpkgs.nixlore.dev>
In-Reply-To: <560885@nixpkgs.nixlore.dev>
References: <560885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560885#issuecomment-5573307130
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 560885`
Commit: [`852322495769b20e3b8eac076d2bfbb130b0cf03`](https://github.com/NixOS/nixpkgs/commit/852322495769b20e3b8eac076d2bfbb130b0cf03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/852322495769b20e3b8eac076d2bfbb130b0cf03..pull/560885/head))
Merge: [`5b07df02182087d9ad55c6617ab19c33986f4291`](https://github.com/NixOS/nixpkgs/commit/5b07df02182087d9ad55c6617ab19c33986f4291)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34141710786/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vkwyx6nrxaqsid3x4z6b3wk47g5c6lz8-tokei-15.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vgng6p30gzl5n5ak4jv28pl8r901azrd-tokei-15.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z7d0j9mq63z032kx0f3nz29hr3dc4ihh-tokei-15.0.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- tokei
