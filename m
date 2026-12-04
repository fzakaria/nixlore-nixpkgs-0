From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ttl: 0.24.1 -> 0.26.0
Date: Fri, 04 Dec 2026 21:34:24 +0000
Message-ID: <597661.c7424856397@nixpkgs.nixlore.dev>
In-Reply-To: <597661@nixpkgs.nixlore.dev>
References: <597661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597661#issuecomment-7424856397
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597661`
Commit: [`fac072ecb44ab6b4507e014cdac0cf563c65901c`](https://github.com/NixOS/nixpkgs/commit/fac072ecb44ab6b4507e014cdac0cf563c65901c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fac072ecb44ab6b4507e014cdac0cf563c65901c..pull/597661/head))
Merge: [`bed1b6f7c1d34efc0cd4c62659ff0de1d46449a6`](https://github.com/NixOS/nixpkgs/commit/bed1b6f7c1d34efc0cd4c62659ff0de1d46449a6)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47427523834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/qnw5jm0x45h635cdfbday9gjbk2mqmdv-ttl-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/21k5knr83vyiqrqbwskq95ickjq3f4ab-ttl-0.26.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ttl
