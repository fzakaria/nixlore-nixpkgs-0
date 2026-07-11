From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aube: 1.9.1 -> 1.26.0
Date: Sat, 11 Jul 2026 08:52:37 +0000
Message-ID: <539678.c4944093548@nixpkgs.nixlore.dev>
In-Reply-To: <539678@nixpkgs.nixlore.dev>
References: <539678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539678#issuecomment-4944093548
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539678`
Commit: [`83d663f412a93b8f67a4411b989ef539eda33eb2`](https://github.com/NixOS/nixpkgs/commit/83d663f412a93b8f67a4411b989ef539eda33eb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83d663f412a93b8f67a4411b989ef539eda33eb2..pull/539678/head))
Merge: [`366a4040c72265ff4211ee79ade2c25a25d61d1a`](https://github.com/NixOS/nixpkgs/commit/366a4040c72265ff4211ee79ade2c25a25d61d1a)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/29145736993/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/0n4jyljgwpampi1jx05f347wr0lhjk9x-aube-1.26.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- aube

---
### `aarch64-linux`
:x: 1 package failed to build:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aube
