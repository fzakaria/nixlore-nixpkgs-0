From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-php: 0.24.2 -> 0.25.2
Date: Thu, 22 Oct 2026 01:59:02 +0000
Message-ID: <566689.c6330849536@nixpkgs.nixlore.dev>
In-Reply-To: <566689@nixpkgs.nixlore.dev>
References: <566689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566689#issuecomment-6330849536
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566689`
Commit: [`a97c108b66e00b952f96a05fcc84d59892a60b18`](https://github.com/NixOS/nixpkgs/commit/a97c108b66e00b952f96a05fcc84d59892a60b18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a97c108b66e00b952f96a05fcc84d59892a60b18..pull/566689/head))
Merge: [`b37bac09837eb5153d50483c7553cde5b210e6ac`](https://github.com/NixOS/nixpkgs/commit/b37bac09837eb5153d50483c7553cde5b210e6ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39707692448/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9v56y3sls56vdl305lh16318j47hp9xa-python3.13-tree-sitter-php-0.25.1-dist \
  /nix/store/jr85ghh8fkhspqyw15vil60xyfw2q6sr-tree-sitter-php-0.25.1 \
  /nix/store/q45y6dlyp3wal65y6j4ykk5dlznlvr26-evil-helix-20250915 \
  /nix/store/dn15br0xa0dwpbdpbrbr499amx793a1m-python3.14-tree-sitter-php-0.25.1 \
  /nix/store/yb5a3z4a9czzr53wzr41lpnmlw6q1w1g-helix-25.07.1 \
  /nix/store/1i9yb5in2ynfsszzknpkamr9ca9jc0kz-python3.13-tree-sitter-php-0.25.1 \
  /nix/store/h08g5mdnfn842y4hw3px42m9f7is77id-python3.14-tree-sitter-php-0.25.1-dist \
  /nix/store/la3q1hk8ija0vrkb40ypcinj7ikfqspl-steelix-0-unstable-2026-10-18 \
  /nix/store/3xglb6fhym765zp4w28048cc00ika5m2-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1l0f0cr6bk8rjybrgngh3ak0skzkrad-python3.13-tree-sitter-php-0.25.1 \
  /nix/store/qvb652jxygwvcqgaa7nd3dnwfsmirlmf-evil-helix-20250915 \
  /nix/store/dgibp6j693i81k15rwyj5r2hd0p1948g-python3.14-tree-sitter-php-0.25.1-dist \
  /nix/store/q2dia2cb8qpgn2zdhmv5bvfk334yxx6c-helix-25.07.1 \
  /nix/store/f9nib7xyx5hcmrd2i3pj941g9za59jz7-steelix-0-unstable-2026-10-18 \
  /nix/store/f94wbcyqwa90vckpmz1cvml3zpzsp94c-python3.14-tree-sitter-php-0.25.1 \
  /nix/store/s51n0hz34ly4nbm00m72df4w1j2lkxqj-diffsitter-0.8.4 \
  /nix/store/jdx78hw17i671g7sfc63aqf62qqcbflp-tree-sitter-php-0.25.1 \
  /nix/store/2xcz7g061md8bcshwqixa4l9nl6wq5hz-python3.13-tree-sitter-php-0.25.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yaz4hxnmfy6p3j9f117pyp9wd8qhhk1d-python3.13-tree-sitter-php-0.25.1-dist \
  /nix/store/39gpf88bw86h7w0lnn2k015zi44fn0qd-helix-25.07.1 \
  /nix/store/ads2f849n5npgs1q2rq0w93d5vqjs9zg-steelix-0-unstable-2026-10-18 \
  /nix/store/hfsr6p657mqacc5bwncqm01ly85l9nya-evil-helix-20250915 \
  /nix/store/y6flc595phrbbvhd9rzw9d0ms0mj23ws-diffsitter-0.8.4 \
  /nix/store/a3bnarh5kl82zf724ark56fjxyaps6q6-python3.13-tree-sitter-php-0.25.1 \
  /nix/store/sq5h2y6iracnyqswcb4w9sc3cln7r0x2-tree-sitter-php-0.25.1 \
  /nix/store/p90nfc7kqkpdh43i3bc5565kihivmlb6-python3.14-tree-sitter-php-0.25.1-dist \
  /nix/store/j4b16symmna8cmvm1gbipp767c25wvvn-python3.14-tree-sitter-php-0.25.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- graphify

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-php
- python314Packages.tree-sitter-grammars.tree-sitter-php
- tree-sitter-grammars.tree-sitter-php
- steelix

---
### `aarch64-linux`

  :x: 1 package failed to build:

- graphify

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-php
- python313Packages.tree-sitter-grammars.tree-sitter-php
- tree-sitter-grammars.tree-sitter-php
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- graphify

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-php
- python314Packages.tree-sitter-grammars.tree-sitter-php
- steelix
- tree-sitter-grammars.tree-sitter-php
