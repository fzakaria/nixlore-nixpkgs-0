From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.63.0 -> 0.63.1
Date: Sat, 03 Oct 2026 18:07:38 +0000
Message-ID: <569893.c5971995567@nixpkgs.nixlore.dev>
In-Reply-To: <569893@nixpkgs.nixlore.dev>
References: <569893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569893#issuecomment-5971995567
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this in stderr:
```
Running SwiftFormat...
error: Unsupported --locale value 'en_US'.
```
Culprit seems to be: https://github.com/nicklockwood/SwiftFormat/pull/2679

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569893 -p swiftformat -p swiftformat.tests`
Commit: [`dfb103a32609e07c5d64ed3552929b098359a26f`](https://github.com/NixOS/nixpkgs/commit/dfb103a32609e07c5d64ed3552929b098359a26f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfb103a32609e07c5d64ed3552929b098359a26f..pull/569893/head))
Merge: [`e1b4e46bc1cfb5a2fc0f059626cf14358fd0b63f`](https://github.com/NixOS/nixpkgs/commit/e1b4e46bc1cfb5a2fc0f059626cf14358fd0b63f)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/37142629394/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m6jpxjrs367gxcnzamvas15fh83zkdvk-swiftformat-test-format \
  /nix/store/9ly323gjkvid1igygs6c4b4dr7jbyq9n-swiftformat-0.63.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/35156s38pmrpdqq7a96zghg46a2q3mx1-swiftformat-0.63.1 \
  /nix/store/fw1f6v7lrra7267w5a0dkbv236hm28wa-swiftformat-test-format
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/961s1n5y5aijnhfnkvhn57cp3mf0qbfk-swiftformat-0.63.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- swiftformat.tests.format

  :white_check_mark: 1 package built:

- swiftformat
