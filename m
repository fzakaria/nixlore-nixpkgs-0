From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oyui: init at 0.2.1
Date: Thu, 18 Jun 2026 16:51:28 +0000
Message-ID: <533020.c4744234322@nixpkgs.nixlore.dev>
In-Reply-To: <533020@nixpkgs.nixlore.dev>
References: <533020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533020#issuecomment-4744234322
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 533020`
Commit: [`afb83d83fc101b365c62713fb14fca032512915c`](https://github.com/NixOS/nixpkgs/commit/afb83d83fc101b365c62713fb14fca032512915c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afb83d83fc101b365c62713fb14fca032512915c..pull/533020/head))
Merge: [`3eea0ebdfc402154e79431e565da12954cc8bee1`](https://github.com/NixOS/nixpkgs/commit/3eea0ebdfc402154e79431e565da12954cc8bee1)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27774554663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/n98n2khcdhgckd18s0x8jzn6b0880x72-oyui-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/i97szqh0hw2yp4555mgzbzpwqnm3i5al-oyui-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/442imn3i96c6csapvfa9ax7gcmardsn6-oyui-0.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oyui
