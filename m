From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] age-plugin-yubikey: 0.5.1 -> 0.6.0
Date: Sat, 05 Dec 2026 13:29:41 +0000
Message-ID: <597922.c7438786071@nixpkgs.nixlore.dev>
In-Reply-To: <597922@nixpkgs.nixlore.dev>
References: <597922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597922#issuecomment-7438786071
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597922 --tests`
Commit: [`6330d7de74d10b00f609b3a5e4d839dc23e13c74`](https://github.com/NixOS/nixpkgs/commit/6330d7de74d10b00f609b3a5e4d839dc23e13c74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6330d7de74d10b00f609b3a5e4d839dc23e13c74..pull/597922/head))
Merge: [`c95362f62312ec671eac64f7b2ad25c303c35879`](https://github.com/NixOS/nixpkgs/commit/c95362f62312ec671eac64f7b2ad25c303c35879)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47524570585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/8qzsf8x5msplb6vgyn35mrx89x292jq5-age-plugin-yubikey-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6nz8crsarl5wisqr79xxz1himm24kg2p-age-plugin-yubikey-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7llbi6wh0jxz5h4b5hxa5x0x7kvhf74k-age-plugin-yubikey-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- age-plugin-yubikey

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- age-plugin-yubikey

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- age-plugin-yubikey
