From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.12.0 -> 2.13.0
Date: Sun, 28 Jun 2026 11:27:54 +0000
Message-ID: <536257.c4825944489@nixpkgs.nixlore.dev>
In-Reply-To: <536257@nixpkgs.nixlore.dev>
References: <536257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536257#issuecomment-4825944489
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536257`
Commit: [`baa2cc5c61896ac96c85e8a44bdd209aaeaac036`](https://github.com/NixOS/nixpkgs/commit/baa2cc5c61896ac96c85e8a44bdd209aaeaac036) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baa2cc5c61896ac96c85e8a44bdd209aaeaac036..pull/536257/head))
Merge: [`a9900e96e528f3895aa605db93a14d02b6a2cbba`](https://github.com/NixOS/nixpkgs/commit/a9900e96e528f3895aa605db93a14d02b6a2cbba)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28320532153/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zsmpnhbmprfqppvmjlnkqnbdgp50n1rz-teams-for-linux-2.13.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- teams-for-linux

---
### `aarch64-linux`
:x: 1 package failed to build:

- teams-for-linux

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- teams-for-linux

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- teams-for-linux
