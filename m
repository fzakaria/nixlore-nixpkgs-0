From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.1 -> 2.9.2
Date: Sun, 26 Oct 2025 18:15:21 +0000
Message-ID: <455908.c3448745597@nixpkgs.nixlore.dev>
In-Reply-To: <455908@nixpkgs.nixlore.dev>
References: <455908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455908#issuecomment-3448745597
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455908`
Commit: [`1fafd0d58da9837a9790fc4172897b091b5b2aaa`](https://github.com/NixOS/nixpkgs/commit/1fafd0d58da9837a9790fc4172897b091b5b2aaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fafd0d58da9837a9790fc4172897b091b5b2aaa..pull/455908/head))
Merge: [`8831c6fa2e96beb2a6356d992f1de3e16d889391`](https://github.com/NixOS/nixpkgs/commit/8831c6fa2e96beb2a6356d992f1de3e16d889391)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18821763882

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n4793vl86bvvpazxwnwl10v1z67lc2zg-ncdu-2.9.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455908-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/25ig8kwsfs1d6x2jid603rbww4q8mmnr-ncdu-2.9.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455908-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9yrv3193g5bsfimxkqf2j3nh0318lcpw-ncdu-2.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
