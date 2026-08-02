From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbtree: init at 0.1.0
Date: Sun, 02 Aug 2026 15:11:01 +0000
Message-ID: <547836.c5158774407@nixpkgs.nixlore.dev>
In-Reply-To: <547836@nixpkgs.nixlore.dev>
References: <547836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547836#issuecomment-5158774407
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well on `aarch64-darwin`:
https://github.com/user-attachments/assets/cde4225c-f8ce-4c13-856d-c95350fc06fe

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547836`
Commit: [`65123d9625d51cc0c2d2d2c539dbabd7cebd5cb3`](https://github.com/NixOS/nixpkgs/commit/65123d9625d51cc0c2d2d2c539dbabd7cebd5cb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65123d9625d51cc0c2d2d2c539dbabd7cebd5cb3..pull/547836/head))
Merge: [`42216c85ffaffcc16e17cf53c3700d19ca5bb398`](https://github.com/NixOS/nixpkgs/commit/42216c85ffaffcc16e17cf53c3700d19ca5bb398)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/30753578434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/396yp6xnphlgx3l03fnl01spinz6j6wp-usbtree-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/pa254kv7q1svk4ffi8xqrmcq3as2xmsv-usbtree-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/xdxxnz3k2zi3yqij3zn5y3zljydwa4ql-usbtree-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- usbtree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- usbtree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- usbtree
