From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] snouty: fix darwin build in sandbox
Date: Sat, 04 Jul 2026 06:46:07 +0000
Message-ID: <538308.c4881029579@nixpkgs.nixlore.dev>
In-Reply-To: <538308@nixpkgs.nixlore.dev>
References: <538308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538308#issuecomment-4881029579
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538308`
Commit: [`25dd1cab88105acba1f9923cdbd74c1ec2f5f341`](https://github.com/NixOS/nixpkgs/commit/25dd1cab88105acba1f9923cdbd74c1ec2f5f341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25dd1cab88105acba1f9923cdbd74c1ec2f5f341..pull/538308/head))
Merge: [`e874475deca6da1805ea11bc69ed2da48dfb7a69`](https://github.com/NixOS/nixpkgs/commit/e874475deca6da1805ea11bc69ed2da48dfb7a69)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28697859611/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rm777xhwhg71fdrmgphr86yj9xkfmdv0-snouty-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8rsfs21y07bj54zlyr4npmjxmq2409xb-snouty-0.5.0
```
---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- snouty

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- snouty
