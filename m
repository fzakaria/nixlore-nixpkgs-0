From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: update source hashes for re-uploaded 8.1.0 tarballs
Date: Sun, 08 Nov 2026 18:15:34 +0000
Message-ID: <584362.c6725216477@nixpkgs.nixlore.dev>
In-Reply-To: <584362@nixpkgs.nixlore.dev>
References: <584362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584362#issuecomment-6725216477
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584362`
Commit: [`1d763dfea617150ecea8de38c923a7840a8416e5`](https://github.com/NixOS/nixpkgs/commit/1d763dfea617150ecea8de38c923a7840a8416e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d763dfea617150ecea8de38c923a7840a8416e5..pull/584362/head))
Merge: [`84a08bd5302cd90a903a875dec345789f0e48d07`](https://github.com/NixOS/nixpkgs/commit/84a08bd5302cd90a903a875dec345789f0e48d07)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42508727961/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kb3msc879b5z9bq0q8fn3alr748n9sj6-anydesk-8.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/zjlwl9fwk9jqcmcyvfx6xq43gcrwgnff-anydesk-8.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
