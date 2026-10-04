From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 4.7.0 -> 4.8.0
Date: Sun, 04 Oct 2026 15:40:49 +0000
Message-ID: <570195.c5981702740@nixpkgs.nixlore.dev>
In-Reply-To: <570195@nixpkgs.nixlore.dev>
References: <570195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570195#issuecomment-5981702740
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`771b17e`](https://github.com/Defelo/nixpkgs-review-gha/commit/771b17eef85a04b7741b1d53e2addd6a8f446872))

Command: `nixpkgs-review pr 570195 --tests`
Commit: [`46201a26b644258f500d61a7cebf9ef7494a0ace`](https://github.com/NixOS/nixpkgs/commit/46201a26b644258f500d61a7cebf9ef7494a0ace) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46201a26b644258f500d61a7cebf9ef7494a0ace..pull/570195/head))
Merge: [`e1876bc239626f5da52ad967b6ec2a2fd3db4de9`](https://github.com/NixOS/nixpkgs/commit/e1876bc239626f5da52ad967b6ec2a2fd3db4de9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37213253448/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fl7clx9n28bz4d5g9pqrccld36rs4dxh-vm-test-run-zipline \
  /nix/store/ay0fbpbccqbhmpscyk5397gzvvilwxan-zipline-4.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b0857v05xfcq0bkc5dmqc2dfrfrypx1l-zipline-4.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- zipline.tests.zipline
:white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
