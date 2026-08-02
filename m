From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.61.1 -> 0.62.1
Date: Sun, 02 Aug 2026 16:27:52 +0000
Message-ID: <548439.c5159225229@nixpkgs.nixlore.dev>
In-Reply-To: <548439@nixpkgs.nixlore.dev>
References: <548439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548439#issuecomment-5159225229
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift on `x86-64_linux` is currently broken on unstable, probably the reason why @r-ryantm hasn't attempted an update. Tracking issue: https://github.com/NixOS/nixpkgs/issues/540320

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548439`
Commit: [`29ca4401c2bd83ff6f8b4481ab67d40359bb4ee3`](https://github.com/NixOS/nixpkgs/commit/29ca4401c2bd83ff6f8b4481ab67d40359bb4ee3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ca4401c2bd83ff6f8b4481ab67d40359bb4ee3..pull/548439/head))
Merge: [`3d03870819a0187a0e81b8eb2c296e39b9aa73a6`](https://github.com/NixOS/nixpkgs/commit/3d03870819a0187a0e81b8eb2c296e39b9aa73a6)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/30753348571/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/c88qmnavrx1fa477y95lda7aw14qa5sc-swiftformat-0.62.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/z6s2lpvmk4sbpl9ij7x2ilv1s1v5jb84-swiftformat-0.62.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- swiftformat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat
