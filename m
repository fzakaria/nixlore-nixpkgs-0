From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.1.5 -> 7.2.1
Date: Fri, 05 Jun 2026 23:40:58 +0000
Message-ID: <528622.c4636419637@nixpkgs.nixlore.dev>
In-Reply-To: <528622@nixpkgs.nixlore.dev>
References: <528622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528622#issuecomment-4636419637
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`55b46ce`](https://github.com/Defelo/nixpkgs-review-gha/commit/55b46ce6ad3e77e3f6fcbcc5b6c51ded6ecd144c))

Command: `nixpkgs-review pr 528622 -a chhoto-url.tests`
Commit: [`146dac3bc8401c6f59976073105df8ab880d774d`](https://github.com/NixOS/nixpkgs/commit/146dac3bc8401c6f59976073105df8ab880d774d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/146dac3bc8401c6f59976073105df8ab880d774d..pull/528622/head))
Merge: [`08748cc68061d6094fc62ef10d3616442ed72fe6`](https://github.com/NixOS/nixpkgs/commit/08748cc68061d6094fc62ef10d3616442ed72fe6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27045664444

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vn92wx4kkzbbrj00xcg67dp7xgns5dk1-vm-test-run-chhoto-url \
  /nix/store/2mj8k92k5da25h8dxmbavcqrzj94f5gi-chhoto-url-7.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l2fy2q5ybg5ycyghiqyz8bx2d0lbkbv4-chhoto-url-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yr7rjhryxf55gjsyxwswv182n41b3wig-chhoto-url-7.2.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
