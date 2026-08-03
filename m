From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.73.0 -> 4.74.0
Date: Mon, 03 Aug 2026 13:29:44 +0000
Message-ID: <548707.c5166953711@nixpkgs.nixlore.dev>
In-Reply-To: <548707@nixpkgs.nixlore.dev>
References: <548707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548707#issuecomment-5166953711
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6d3756a`](https://github.com/Defelo/nixpkgs-review-gha/commit/6d3756a0bd84547d937cc6a3432e5d22b4b1ffb4))

Command: `nixpkgs-review pr 548707`
Commit: [`51654a1e96393696f289e13f849dc845abf86d19`](https://github.com/NixOS/nixpkgs/commit/51654a1e96393696f289e13f849dc845abf86d19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51654a1e96393696f289e13f849dc845abf86d19..pull/548707/head))
Merge: [`09a69feee94f62690ec55a47d2a784fcb8a16986`](https://github.com/NixOS/nixpkgs/commit/09a69feee94f62690ec55a47d2a784fcb8a16986)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/30817714202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/gmkg17z965zjja1jl70wb087qm792d3f-gitlab-ci-local-4.74.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/rwmgrc9jmbzh7lvpdwlx8hbc6i5mwlcv-gitlab-ci-local-4.74.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/hv11qrvm0k0xjacyi928cfblxnzrbn6v-gitlab-ci-local-4.74.0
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
