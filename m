From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitops: init at 1.15.0
Date: Tue, 30 Jun 2026 13:21:57 +0000
Message-ID: <536838.c4843932472@nixpkgs.nixlore.dev>
In-Reply-To: <536838@nixpkgs.nixlore.dev>
References: <536838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536838#issuecomment-4843932472
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536838`
Commit: [`d7524656d6ff8c58878c8549f943b3b9256a59b3`](https://github.com/NixOS/nixpkgs/commit/d7524656d6ff8c58878c8549f943b3b9256a59b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7524656d6ff8c58878c8549f943b3b9256a59b3..pull/536838/head))
Merge: [`c0637465f1c2b585c11b546ce88f43ee72b4c526`](https://github.com/NixOS/nixpkgs/commit/c0637465f1c2b585c11b546ce88f43ee72b4c526)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28446969414/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bh09sa03gr2fhm60xdjv2cr2mr4svybr-kitops-1.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n111d4vbfn118xz9f7rhpk7idg3v6177-kitops-1.15.0
```
---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- kitops

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- kitops
