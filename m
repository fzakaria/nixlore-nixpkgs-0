From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.26.30 -> 1.26.31
Date: Fri, 06 Nov 2026 22:20:18 +0000
Message-ID: <583846.c6697276422@nixpkgs.nixlore.dev>
In-Reply-To: <583846@nixpkgs.nixlore.dev>
References: <583846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583846#issuecomment-6697276422
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 583846`
Commit: [`ff8816af0ed982e8b6dbd243d8e73a1186139597`](https://github.com/NixOS/nixpkgs/commit/ff8816af0ed982e8b6dbd243d8e73a1186139597) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff8816af0ed982e8b6dbd243d8e73a1186139597..pull/583846/head))
Merge: [`6bb79619324773c8c9baac9bbeb1a6611a3f4a1c`](https://github.com/NixOS/nixpkgs/commit/6bb79619324773c8c9baac9bbeb1a6611a3f4a1c)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42290938629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/85l7cnp6lh8q3vg43g478qsacc9z0158-veracrypt-1.26.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p2661nwn4481mg0chgmyd644i35id2hz-veracrypt-1.26.31
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- veracrypt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- veracrypt

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
