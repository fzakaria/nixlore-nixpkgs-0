From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotext: 5.3.2 -> 6.1.0
Date: Thu, 22 Oct 2026 11:24:24 +0000
Message-ID: <565159.c6339554725@nixpkgs.nixlore.dev>
In-Reply-To: <565159@nixpkgs.nixlore.dev>
References: <565159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565159#issuecomment-6339554725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565159`
Commit: [`59e7ef069993a69a4cc6fb850bdb6114f8bba40d`](https://github.com/NixOS/nixpkgs/commit/59e7ef069993a69a4cc6fb850bdb6114f8bba40d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59e7ef069993a69a4cc6fb850bdb6114f8bba40d..pull/565159/head))
Merge: [`3350a4d197937ea16cced9b3f35f96ea170e67d0`](https://github.com/NixOS/nixpkgs/commit/3350a4d197937ea16cced9b3f35f96ea170e67d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39769011542/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bl9jfghc2808d8xxpgxkrrxixnc76sbq-python3.14-plotext-6.1.0 \
  /nix/store/qc2gzpjc307pyixina828shcwzvl1h0w-python3.13-plotext-6.1.0 \
  /nix/store/qzkiv7365pfw2mgsz8v811lwsnq9f10i-python3.13-plotext-6.1.0-dist \
  /nix/store/rfwn00kgvaxjgik68kbqnk3pgk10b2l9-python3.14-plotext-6.1.0-dist \
  /nix/store/5x1vqjwnp1ldjzvl27gj43yzd61japjc-bagels-0.3.12 \
  /nix/store/aks46x0f5jszxmi4qcricfm506im83m9-bagels-0.3.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z838iwlc48a7h8y96j930r7f057f7zsi-bagels-0.3.12-dist \
  /nix/store/k2r59ivvrg95rznk86av51kdg33pi5jn-python3.14-plotext-6.1.0 \
  /nix/store/q3py6zvgbnr6hasaajyip0dns3birzql-python3.14-plotext-6.1.0-dist \
  /nix/store/0fpksiy32g4bngid67zrhw5lfxzwivdy-bagels-0.3.12 \
  /nix/store/agynk1lpncf2lddf5w4vr6cn0afwb771-python3.13-plotext-6.1.0-dist \
  /nix/store/2h5xiylp4v0zy3mx6k7qiaiizqgvpcw2-python3.13-plotext-6.1.0
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.textual-plotext
- python314Packages.fumis
- python313Packages.fumis
- python314Packages.textual-plotext
- shrinkray
- unblob
- tests.home-assistant-components.fumis

  :white_check_mark: 3 packages built:

- python313Packages.plotext
- bagels
- python314Packages.plotext

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python314Packages.fumis
- python314Packages.textual-plotext
- python313Packages.textual-plotext
- python313Packages.fumis
- shrinkray
- unblob
- tests.home-assistant-components.fumis

  :white_check_mark: 3 packages built:

- python313Packages.plotext
- bagels
- python314Packages.plotext

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- bagels
- python313Packages.fumis
- python313Packages.plotext
- python313Packages.textual-plotext
- python314Packages.fumis
- python314Packages.plotext
- python314Packages.textual-plotext
- unblob
