From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Fri, 04 Dec 2026 19:57:49 +0000
Message-ID: <596128.c7422628176@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7422628176
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 596128 --tests`
Commit: [`843ddba4ea41d549272e46e718f23776c1a2e14e`](https://github.com/NixOS/nixpkgs/commit/843ddba4ea41d549272e46e718f23776c1a2e14e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/843ddba4ea41d549272e46e718f23776c1a2e14e..pull/596128/head))
Merge: [`6f8c1f43078bfa2e24cb6e4e9a22544b150b6942`](https://github.com/NixOS/nixpkgs/commit/6f8c1f43078bfa2e24cb6e4e9a22544b150b6942)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47410218827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/br0x2a5zip6d61zy2vp6kci82fa3c3l1-nixpkgs-manual-27.05 \
  /nix/store/6w0xx1dqkycs0k4x91da2yrdlgnxk3hy-passage-1.7.4a2 \
  /nix/store/2sf5127wfyi20kyx1knnq5h80yg1nrjj-source-salted-fr3qghhi8id1 \
  /nix/store/a5jxic1jgj1igawi298izmzp9sxvpwdr-age-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/01fbdvdgzg7bybdyjphgp6da8vdwxjjx-passage-1.7.4a2 \
  /nix/store/2vg2qyghfrpqznyy86q68ajy4c2slc05-age-1.4.0 \
  /nix/store/vh6v1sjk353va49hnfvxvlj5gha0gyg3-source-salted-fmskd64cdl39 \
  /nix/store/d72fkbqlx09dx5g3prgxapi8n0gwlcxm-nixpkgs-manual-27.05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6ywg71w1i5jbx4az5p9xmacvakgfa77f-age-1.4.0 \
  /nix/store/w1nddg2gdk9hx6n349mwj7440hzs66x5-nixpkgs-manual-27.05 \
  /nix/store/hjcjfqhli92kx5asizx8p4cy6n3fgbk4-passage-1.7.4a2 \
  /nix/store/3ka84zis4sqh9101vka123njpsm4q9hi-source-salted-7g7w1rg2wnms
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 3 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
- age-plugin-tpm.tests.decrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- nixpkgs-manual
- passage

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- passage
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- age
- nixpkgs-manual
- passage
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt
