From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mise: 2026.7.1 -> 2026.7.2
Date: Wed, 08 Jul 2026 15:05:53 +0000
Message-ID: <539624.c4916219306@nixpkgs.nixlore.dev>
In-Reply-To: <539624@nixpkgs.nixlore.dev>
References: <539624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539624#issuecomment-4916219306
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539624`
Commit: [`200a5ace51e7e8fa3c84a0a37d196669f726bd8f`](https://github.com/NixOS/nixpkgs/commit/200a5ace51e7e8fa3c84a0a37d196669f726bd8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/200a5ace51e7e8fa3c84a0a37d196669f726bd8f..pull/539624/head))
Merge: [`2f0aab325e77d3f7cc14875c563274d073ced38e`](https://github.com/NixOS/nixpkgs/commit/2f0aab325e77d3f7cc14875c563274d073ced38e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28950141235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7vipd2swbkzsvn697lc622fh3m6r9cdx-mise-2026.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j8n6avzmh1jj8qj8mxnk9zilcknbbjmq-mise-2026.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h5mc3fyd88d0zdwy10yksnax5rdni127-mise-2026.7.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mise
