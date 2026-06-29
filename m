From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Mon, 29 Jun 2026 15:48:27 +0000
Message-ID: <536693.c4834414792@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693#issuecomment-4834414792
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536693`
Commit: [`51d13e959ce4ab9082db71d555860f10bd313201`](https://github.com/NixOS/nixpkgs/commit/51d13e959ce4ab9082db71d555860f10bd313201) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51d13e959ce4ab9082db71d555860f10bd313201..pull/536693/head))
Merge: [`b80216ca01a5b02316fef460a1440bf89be366fc`](https://github.com/NixOS/nixpkgs/commit/b80216ca01a5b02316fef460a1440bf89be366fc)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28383063735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9kfrx2jdrj78hwkclagw2q472q1sn4fq-libdjinterop-0.27.1 \
  /nix/store/5a6r4nipxgk8i99v7rnw5djv6wasq0m1-mixxx-2.5.6 \
  /nix/store/yki545278rjcfxszs3his4qm3v7ik31i-libdjinterop-0.27.1-dev
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- libdjinterop
- mixxx

---
### `aarch64-linux`
:x: 2 packages failed to build:

- libdjinterop
- mixxx

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- libdjinterop

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- libdjinterop
