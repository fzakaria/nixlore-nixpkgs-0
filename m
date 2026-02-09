From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: use wrapGAppsHook3 instead of manual wrapping
Date: Mon, 09 Feb 2026 04:08:39 +0000
Message-ID: <476093.c3869169858@nixpkgs.nixlore.dev>
In-Reply-To: <476093@nixpkgs.nixlore.dev>
References: <476093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476093#issuecomment-3869169858
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#476093](https://github.com/NixOS/nixpkgs/pull/476093)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476093`
Commit: [`68b4872472e56f97c6e5f6e7e10a676c4233584c`](https://github.com/NixOS/nixpkgs/commit/68b4872472e56f97c6e5f6e7e10a676c4233584c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68b4872472e56f97c6e5f6e7e10a676c4233584c..pull/476093/head))
Merge: [`a6827c9fa9a381bc264ae9b0f206ce57bb852e05`](https://github.com/NixOS/nixpkgs/commit/a6827c9fa9a381bc264ae9b0f206ce57bb852e05)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/21811845500

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476093-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ahm5gbn3a3rfv7z4g5iz1833y402whmq-picoscope-7.2.6.7136
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picoscope
