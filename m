From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] progress-tracker: fix build due to missing include
Date: Sat, 14 Nov 2026 13:00:38 +0000
Message-ID: <588157.c6877621779@nixpkgs.nixlore.dev>
In-Reply-To: <588157@nixpkgs.nixlore.dev>
References: <588157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588157#issuecomment-6877621779
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 588157`
Commit: [`3411eb9300eb6630e54c3a26920ce6fa592c85a5`](https://github.com/NixOS/nixpkgs/commit/3411eb9300eb6630e54c3a26920ce6fa592c85a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3411eb9300eb6630e54c3a26920ce6fa592c85a5..pull/588157/head))
Merge: [`2003cfd313edf32807f11de761d221418e85c881`](https://github.com/NixOS/nixpkgs/commit/2003cfd313edf32807f11de761d221418e85c881)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43597019511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/wqi7wid8iz0jpmnhvsldw2hb9zr6siwy-progress-tracker-1.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/76wbk6hxmnx6l9fd9kbrzjfjm1bgqini-progress-tracker-1.7.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- progress-tracker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- progress-tracker
