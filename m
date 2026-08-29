From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peacock: 8.8.1 -> 8.9.0
Date: Sat, 29 Aug 2026 04:30:26 +0000
Message-ID: <557433.c5460339835@nixpkgs.nixlore.dev>
In-Reply-To: <557433@nixpkgs.nixlore.dev>
References: <557433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557433#issuecomment-5460339835
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting here because the other PR has 50+ reviewers.

I rebased https://github.com/NixOS/nixpkgs/pull/555729 and I can confirm it seems to be building fine with Yarn 4.18.0

:white_check_mark: nixpkgs-review result for #555729
Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p peacock`
Commit: [`ed97fe4d109d051c17e201602e5a12561c056201`](https://github.com/NixOS/nixpkgs/commit/ed97fe4d109d051c17e201602e5a12561c056201) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed97fe4d109d051c17e201602e5a12561c056201..pull/555729/head))
Merge: [`115c513337b00130ab883072ce5897b5dff6a83c`](https://github.com/NixOS/nixpkgs/commit/115c513337b00130ab883072ce5897b5dff6a83c)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33233151414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jbw9s7z9v91gf8zpidyrnkjmjr2ybly5-peacock-8.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/pyb4gd88l43s74n1nhacs1c21zrij1x0-peacock-8.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- peacock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- peacock
