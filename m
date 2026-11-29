From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] traefik: 3.7.16 -> 3.8.0
Date: Sun, 29 Nov 2026 17:59:58 +0000
Message-ID: <595143.c7260127620@nixpkgs.nixlore.dev>
In-Reply-To: <595143@nixpkgs.nixlore.dev>
References: <595143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595143#issuecomment-7260127620
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595143 --tests`
Commit: [`86b6e930affb68c5c54b247f2521db96089adbe7`](https://github.com/NixOS/nixpkgs/commit/86b6e930affb68c5c54b247f2521db96089adbe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86b6e930affb68c5c54b247f2521db96089adbe7..pull/595143/head))
Merge: [`1d96ce0c6a0ce766f478b796295ab162f738a7f8`](https://github.com/NixOS/nixpkgs/commit/1d96ce0c6a0ce766f478b796295ab162f738a7f8)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46290241405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4nw1hlx00jvdw3hjr5q533f3s47kmrd2-vm-test-run-traefik \
  /nix/store/5k11k2fmxcv0jrc9j3ss49blm3hzrabs-traefik-3.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rlmdzg1vmfnrs42di58fap10bzi5nxn4-traefik-3.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/85i98dvm272bf916ci5f32fddh478l0r-traefik-3.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- traefik.tests.traefik
:white_check_mark: 1 package built:

- traefik

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- traefik
:grey_question: 1 package not supported on this runner:

- traefik.tests.traefik

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- traefik
