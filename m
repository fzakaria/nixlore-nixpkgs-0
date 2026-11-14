From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: fix build no vendor zstd
Date: Sat, 14 Nov 2026 16:41:58 +0000
Message-ID: <588220.c6880863953@nixpkgs.nixlore.dev>
In-Reply-To: <588220@nixpkgs.nixlore.dev>
References: <588220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588220#issuecomment-6880863953
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588220`
Commit: [`bf30a656d7e3aaa3bfc2b5353f2650489e126e4a`](https://github.com/NixOS/nixpkgs/commit/bf30a656d7e3aaa3bfc2b5353f2650489e126e4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf30a656d7e3aaa3bfc2b5353f2650489e126e4a..pull/588220/head))
Merge: [`5211623a3d7a76dadc894a1a5d791ecaaa3d0c7f`](https://github.com/NixOS/nixpkgs/commit/5211623a3d7a76dadc894a1a5d791ecaaa3d0c7f)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43609973698/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/n824q7jl92fr57vzsm92prl8mbgjk58c-qdrant-1.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/q8xzvc2p3vpbn5h62pa10dbby831d29f-qdrant-1.18.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hycmijg3555vq0268k5skkbv2a84cw15-qdrant-1.18.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- qdrant

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- qdrant

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qdrant
