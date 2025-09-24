From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.16.2 -> 0.17.0, uiua-unstable: 0.17.0-rc.2 -> 0.17.0
Date: Wed, 24 Sep 2025 06:03:10 +0000
Message-ID: <445712.c3326667648@nixpkgs.nixlore.dev>
In-Reply-To: <445712@nixpkgs.nixlore.dev>
References: <445712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445712#issuecomment-3326667648
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445712 -a uiua.tests -a uiua-unstable.tests`
Commit: [`63cf73bef6f43be042519d3bf634cbb28a54a478`](https://github.com/NixOS/nixpkgs/commit/63cf73bef6f43be042519d3bf634cbb28a54a478) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63cf73bef6f43be042519d3bf634cbb28a54a478..pull/445712/head))
Merge: [`56a6f4a67fed4267c2eb3e1e95b85a5f2ef89092`](https://github.com/NixOS/nixpkgs/commit/56a6f4a67fed4267c2eb3e1e95b85a5f2ef89092)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17967406478

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445712-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0l8ri1gfcvdpxnxz7yr8xlkmk0lssk89-uiua-0.17.0 \
  /nix/store/zafzkbyg8j2g583g16ha2y1hkglxglg1-uiua-test-run \
  /nix/store/8a4x3gmamlkqdzvrnfj3bmnl5cqc0603-uiua386-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445712-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p29kwpaxhp1gblv9dfd2xsk3i6smfiwj-uiua-0.17.0 \
  /nix/store/h3z9yppl4az3rzm23qfjmw40qja3g7ki-uiua-test-run \
  /nix/store/rkc3c3y7g2mmxmbq86yqddhg4v7ankd4-uiua386-0.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445712-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vbi5rfs4wv7zs98g77wk07mxkrjiiiby-uiua-0.17.0 \
  /nix/store/vcd9bfbx9jynmw8bpdw7lj2jp83k14p1-uiua-test-run \
  /nix/store/s5vkskrxlv1pfsjvwf43wxrdasks93q7-uiua386-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445712-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h1q5ip2jj6svx1p8is7zw0ic8py2a3nn-uiua-0.17.0 \
  /nix/store/nj4fsv6ml5jv41bscmw2260b99z1gw3q-uiua-test-run \
  /nix/store/966sag7r6z0ybpkv9d8qk6v5ad7ykf8c-uiua386-0.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
