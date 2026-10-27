From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.63.1 -> 0.64.3
Date: Tue, 27 Oct 2026 06:24:06 +0000
Message-ID: <579398.c6435301675@nixpkgs.nixlore.dev>
In-Reply-To: <579398@nixpkgs.nixlore.dev>
References: <579398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579398#issuecomment-6435301675
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 579398 -p swiftformat -p swiftformat.tests`
Commit: [`c883e8c2d0cec49a812ac01b5b95d8bb1965a231`](https://github.com/NixOS/nixpkgs/commit/c883e8c2d0cec49a812ac01b5b95d8bb1965a231) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c883e8c2d0cec49a812ac01b5b95d8bb1965a231..pull/579398/head))
Merge: [`c27f8a8907efa93069b023f69dbefe0a4a714c5c`](https://github.com/NixOS/nixpkgs/commit/c27f8a8907efa93069b023f69dbefe0a4a714c5c)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/40460214409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/h9qmwhjdz8v56a4pad50mmyc430rmgzz-swiftformat-test-format \
  /nix/store/729w67xd3rzv2nwv07ag4f6jb6kynbwn-swiftformat-0.64.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/sisnr27g2dlbi39cbm2k07b6qg5pvq89-swiftformat-test-format \
  /nix/store/3xv6b6f278z7kmgl143w8jgbi6sy8w4y-swiftformat-0.64.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-linux`

Swift is currently broken https://github.com/NixOS/nixpkgs/blob/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix#L565-L567

  :fast_forward: 2 packages marked as broken and skipped:

- swiftformat
- swiftformat.tests.format

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat
