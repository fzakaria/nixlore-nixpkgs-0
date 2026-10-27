From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flap-alerted: 4.5.0 -> 4.6.0
Date: Tue, 27 Oct 2026 14:59:44 +0000
Message-ID: <579680.c6445373422@nixpkgs.nixlore.dev>
In-Reply-To: <579680@nixpkgs.nixlore.dev>
References: <579680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579680#issuecomment-6445373422
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 579680 --tests`
Commit: [`d9d7e8d1e83dc57ae24e9ce76b36980300ae5f51`](https://github.com/NixOS/nixpkgs/commit/d9d7e8d1e83dc57ae24e9ce76b36980300ae5f51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9d7e8d1e83dc57ae24e9ce76b36980300ae5f51..pull/579680/head))
Merge: [`913c6c8e670bab0169c206726f806d251356fc5b`](https://github.com/NixOS/nixpkgs/commit/913c6c8e670bab0169c206726f806d251356fc5b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40525523885/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/855fgdlzj19qkh4gklqj3233lr45vmyq-vm-test-run-flap-alerted \
  /nix/store/l2bhyg7mhnqawlnn48dwyfzcp8wq9lxk-flap-alerted-4.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sds319p6xcv5fzj75cppqnx9fqyy5qcs-flap-alerted-4.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bpk2ci0zag9m1hpvazy3ipwlh0dr6gvm-flap-alerted-4.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- flap-alerted.tests.flap-alerted
:white_check_mark: 1 package built:

- flap-alerted

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- flap-alerted
:grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- flap-alerted
:grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted
