From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfk: 0.14.19 -> 0.19.18
Date: Fri, 23 Oct 2026 12:25:33 +0000
Message-ID: <552026.c6364824573@nixpkgs.nixlore.dev>
In-Reply-To: <552026@nixpkgs.nixlore.dev>
References: <552026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552026#issuecomment-6364824573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552026`
Commit: [`7dfa0f52d6856835f11134f10818ef047702325b`](https://github.com/NixOS/nixpkgs/commit/7dfa0f52d6856835f11134f10818ef047702325b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dfa0f52d6856835f11134f10818ef047702325b..pull/552026/head))
Merge: [`cb096346d6d18f7a82d4ad170becce313f7a543b`](https://github.com/NixOS/nixpkgs/commit/cb096346d6d18f7a82d4ad170becce313f7a543b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951558788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1hjv51c63wzhar1q49yrc9qzbb8m8ps0-lfk-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pw8gv38mmfi84xpydv9864738jrgaqa-lfk-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxqivr6488ijvax32lqy4v8nkd309iz7-lfk-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lfk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lfk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lfk
