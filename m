From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: fix build
Date: Sat, 11 Jul 2026 02:17:30 +0000
Message-ID: <540584.c4941556202@nixpkgs.nixlore.dev>
In-Reply-To: <540584@nixpkgs.nixlore.dev>
References: <540584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540584#issuecomment-4941556202
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540584`
Commit: [`691846b598e37342cac6f6235cf5114114a5e365`](https://github.com/NixOS/nixpkgs/commit/691846b598e37342cac6f6235cf5114114a5e365) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/691846b598e37342cac6f6235cf5114114a5e365..pull/540584/head))
Merge: [`12d7ca94c03275f3b74c232ae4ee96e9160839a7`](https://github.com/NixOS/nixpkgs/commit/12d7ca94c03275f3b74c232ae4ee96e9160839a7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29135966533/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7cp5pjm33szkyhfa9f7jkzi9mv9ypl9y-sherlock-0.16.0-unstable-2026-05-09 \
  /nix/store/myy8cv3nqrsxhi7fvw59ahfw9q23rmsz-sherlock-0.16.0-unstable-2026-05-09-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s66cy82hqkvmqvdkhsqzyn66467lb1c2-sherlock-0.16.0-unstable-2026-05-09-dist \
  /nix/store/2bd6nkpp365ayvjyays86jd6sshspmg2-sherlock-0.16.0-unstable-2026-05-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fqjfy1571w2r8w9azxwy8irhrfbcx1c9-sherlock-0.16.0-unstable-2026-05-09 \
  /nix/store/8h4rnm7ciy5sick4r7zhjnxp27ryg7gw-sherlock-0.16.0-unstable-2026-05-09-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sherlock

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sherlock

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sherlock
