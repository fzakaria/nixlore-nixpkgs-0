From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katex: 0.16.28 -> 0.18.4
Date: Sun, 23 Aug 2026 11:47:59 +0000
Message-ID: <555719.c5385832405@nixpkgs.nixlore.dev>
In-Reply-To: <555719@nixpkgs.nixlore.dev>
References: <555719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555719#issuecomment-5385832405
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555719 -p katex -p katex.tests`
Commit: [`c8d19bfb423d6188a95387629b27a2b8edf9e9dd`](https://github.com/NixOS/nixpkgs/commit/c8d19bfb423d6188a95387629b27a2b8edf9e9dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8d19bfb423d6188a95387629b27a2b8edf9e9dd..pull/555719/head))
Merge: [`900517fdef90a011960dad2a100e6919517be7fc`](https://github.com/NixOS/nixpkgs/commit/900517fdef90a011960dad2a100e6919517be7fc)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/32637295064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/648cwy6z3h9dznvwywwsv3ysbw46cqji-katex-0.18.4 \
  /nix/store/s7xmk730bl9jmcz8f1w4n9l2yfzzcan0-simple-mathml-output-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jvk9qvhrlchy5az7ydpx9ca32xc5fzh1-simple-mathml-output-test \
  /nix/store/s7g9sj2vcnm9p6bgqy4i9x9b3d6b29hi-katex-0.18.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/rs93k62mh14ab18s75wz5p3z5vfldb80-simple-mathml-output-test \
  /nix/store/98jgzc9d670drfqcnk7lnhn4q1zp9fka-katex-0.18.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- katex
- katex.tests.mathml

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- katex
- katex.tests.mathml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- katex
- katex.tests.mathml
