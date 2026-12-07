From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.5 -> 1.2.0
Date: Mon, 07 Dec 2026 04:36:29 +0000
Message-ID: <598548.c7471915283@nixpkgs.nixlore.dev>
In-Reply-To: <598548@nixpkgs.nixlore.dev>
References: <598548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598548#issuecomment-7471915283
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598548`
Commit: [`f1bd12ffec371b3db519871b8c9a82476abbb147`](https://github.com/NixOS/nixpkgs/commit/f1bd12ffec371b3db519871b8c9a82476abbb147) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1bd12ffec371b3db519871b8c9a82476abbb147..pull/598548/head))
Merge: [`de4a639cecb1c1b5529284b20956ea80c2a59bae`](https://github.com/NixOS/nixpkgs/commit/de4a639cecb1c1b5529284b20956ea80c2a59bae)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/47749472296/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/7m52dzwhnhn1hcjcl69kxgryw9n3061m-desync-1.2.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- desync

---
### `aarch64-linux`
:x: 1 package failed to build:

- desync

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- desync
