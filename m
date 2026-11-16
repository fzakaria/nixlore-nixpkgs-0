From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Mon, 16 Nov 2026 06:32:31 +0000
Message-ID: <548520.c6909246025@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#issuecomment-6909246025
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 548520`
Commit: [`619cca8e8e8840df58cdf155f7ce7efc0c4afa05`](https://github.com/NixOS/nixpkgs/commit/619cca8e8e8840df58cdf155f7ce7efc0c4afa05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/619cca8e8e8840df58cdf155f7ce7efc0c4afa05..pull/548520/head))
Merge: [`8c105b7d37b4890433cd59758b1d0784f6e297f3`](https://github.com/NixOS/nixpkgs/commit/8c105b7d37b4890433cd59758b1d0784f6e297f3)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/43813144342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/304107plsg75yg8h160qxc1kngwrq96g-nixpkgs-manual-26.11 \
  /nix/store/ymzfaip2khl98y1gbg88dg3fw6paf1x1-open-apple-macros-1.4.1 \
  /nix/store/kymjg3mzrj7pdlg5qly2clx9zyvjnpvw-xtool-1.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/fgv5amaflvwvghpd18cid0ivi7ajqkvr-xtool-1.24.0 \
  /nix/store/d7fhl6c5zn3hpn9jjfcx2rzs58qrsypj-nixpkgs-manual-26.11 \
  /nix/store/4fi8rkf8q5v9qpqrrsx8524ya58fw1g2-open-apple-macros-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/lmhchv9isianspwvkj34h069dxcb9xx0-nixpkgs-manual-26.11 \
  /nix/store/ingb2rqdc5pvbpj6b6jmv58prngvffjq-swipeaerospace-0.3.3 \
  /nix/store/s64wq34m8212p3ijg7al9dcmdfrbdsm0-handy-0.10.0 \
  /nix/store/llrm9z4fr3xrm2kyivmq8hn4zfr63ijk-xtool-1.24.0 \
  /nix/store/xw05rl7k4q4401xfig15qjyvf2dshgj6-open-apple-macros-1.4.1 \
  /nix/store/z51ykg3jsbjj1qb4cbpgfdp3a0pzfda1-rectangle-2.0.4
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- open-apple-macros
- xtool

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- open-apple-macros
- xtool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- handy
- nixpkgs-manual
- open-apple-macros
- rectangle
- swipeaerospace
- xtool
