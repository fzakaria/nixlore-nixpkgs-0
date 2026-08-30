From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.74.0 -> 4.75.1
Date: Sun, 30 Aug 2026 23:12:20 +0000
Message-ID: <558111.c5471852480@nixpkgs.nixlore.dev>
In-Reply-To: <558111@nixpkgs.nixlore.dev>
References: <558111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558111#issuecomment-5471852480
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 558111`
Commit: [`7d6dabf78e8fb4fc26152190182fa4ce82cc2fd0`](https://github.com/NixOS/nixpkgs/commit/7d6dabf78e8fb4fc26152190182fa4ce82cc2fd0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d6dabf78e8fb4fc26152190182fa4ce82cc2fd0..pull/558111/head))
Merge: [`d25cd96a7a4027b30cfc7e72adbc229da3b00105`](https://github.com/NixOS/nixpkgs/commit/d25cd96a7a4027b30cfc7e72adbc229da3b00105)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/33340924753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/gp61wiqvy7i7pr62a8i8xvs598p4h1p7-gitlab-ci-local-4.75.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/kc34vcxyz13i3lgq8zzvwxm02nxlj0mw-gitlab-ci-local-4.75.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/6rykhzlr8klmxbxmx62lb2j7kkm25c6c-gitlab-ci-local-4.75.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitlab-ci-local
