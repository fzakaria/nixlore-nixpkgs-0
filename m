From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: regenerate hashes
Date: Sun, 08 Nov 2026 17:57:57 +0000
Message-ID: <584916.c6725022588@nixpkgs.nixlore.dev>
In-Reply-To: <584916@nixpkgs.nixlore.dev>
References: <584916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584916#issuecomment-6725022588
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584916`
Commit: [`27caaa1233d0d336b3ece8eb132028fce0118882`](https://github.com/NixOS/nixpkgs/commit/27caaa1233d0d336b3ece8eb132028fce0118882) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27caaa1233d0d336b3ece8eb132028fce0118882..pull/584916/head))
Merge: [`3bcd2a8ad9049b0f56710bfbc0f1b35a819d5e46`](https://github.com/NixOS/nixpkgs/commit/3bcd2a8ad9049b0f56710bfbc0f1b35a819d5e46)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42507324297/attempts/1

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
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
