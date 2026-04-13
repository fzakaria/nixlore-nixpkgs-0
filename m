From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-httpbin: 2.21.0 -> 2.22.0
Date: Mon, 13 Apr 2026 23:03:55 +0000
Message-ID: <509757.c4240164666@nixpkgs.nixlore.dev>
In-Reply-To: <509757@nixpkgs.nixlore.dev>
References: <509757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509757#issuecomment-4240164666
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509757 -a go-httpbin.tests`
Commit: [`c462991f1a648979ade1615c0307fa05cdc829b1`](https://github.com/NixOS/nixpkgs/commit/c462991f1a648979ade1615c0307fa05cdc829b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c462991f1a648979ade1615c0307fa05cdc829b1..pull/509757/head))
Merge: [`683d93fd8c4a0fd7823cd2eb10b11e4d604e6969`](https://github.com/NixOS/nixpkgs/commit/683d93fd8c4a0fd7823cd2eb10b11e4d604e6969)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24371198802

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5r7xy1yhmrnhrfbhfkhyycg5zk6gzfzm-go-httpbin-2.22.0 \
  /nix/store/h8wc8ppw4mb0rsgmgbvnwjrmw1avqqw6-vm-test-run-go-httpbin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ccx7p9plbvabkcqr2c7pc5y7y40bq07a-go-httpbin-2.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qb4r7pi29c233zkf21x3cm9p4wfv5wm6-go-httpbin-2.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go-httpbin
- go-httpbin.tests.go-httpbin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-httpbin

  :grey_question: 1 package not supported by the current system:

- go-httpbin.tests.go-httpbin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- go-httpbin

  :grey_question: 1 package not supported by the current system:

- go-httpbin.tests.go-httpbin
