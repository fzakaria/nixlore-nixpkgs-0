From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memento: replace dependency on mpv by mpv-unwrapped
Date: Fri, 04 Dec 2026 14:50:26 +0000
Message-ID: <597292.c7414938550@nixpkgs.nixlore.dev>
In-Reply-To: <597292@nixpkgs.nixlore.dev>
References: <597292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597292#issuecomment-7414938550
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597292 --tests`
Commit: [`df9b453121e3c5ff8ec0dda430ab36637baeb237`](https://github.com/NixOS/nixpkgs/commit/df9b453121e3c5ff8ec0dda430ab36637baeb237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df9b453121e3c5ff8ec0dda430ab36637baeb237..pull/597292/head))
Merge: [`1bfcf931a55c7c554b2f2a5c20507814aecbe4a3`](https://github.com/NixOS/nixpkgs/commit/1bfcf931a55c7c554b2f2a5c20507814aecbe4a3)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47357315615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/5s96d7sbkvndhfivh32kjhrlfk7f9504-memento-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/dfh322bpvngl1bkbc1fhqvhpx1ny4y83-memento-2.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- memento

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- memento
