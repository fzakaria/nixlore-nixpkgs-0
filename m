From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: Enable git LFS for pulling the images
Date: Tue, 16 Jun 2026 12:41:53 +0000
Message-ID: <532309.c4718841437@nixpkgs.nixlore.dev>
In-Reply-To: <532309@nixpkgs.nixlore.dev>
References: <532309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532309#issuecomment-4718841437
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b54ed01`](https://github.com/Defelo/nixpkgs-review-gha/commit/b54ed0152b7f6457630cfaa4e6a1e7502e16622f))

Command: `nixpkgs-review pr 532309 -a chhoto-url.tests`
Commit: [`ae3ccb50a84a91ce7732deba833d80ff7fa248e9`](https://github.com/NixOS/nixpkgs/commit/ae3ccb50a84a91ce7732deba833d80ff7fa248e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae3ccb50a84a91ce7732deba833d80ff7fa248e9..pull/532309/head))
Merge: [`224a410cbb416cdc869b8bbdae22c8a18cd00d05`](https://github.com/NixOS/nixpkgs/commit/224a410cbb416cdc869b8bbdae22c8a18cd00d05)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27617940634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9smyiks5qdlbh7nln69y1ffsfpp5mszb-chhoto-url-7.2.1 \
  /nix/store/znz5mrvc76wlpidpkhyp6dng927ccc7c-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wks02xjmwvcgd40f9pjz1xlq8c8nqib5-chhoto-url-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pkjnr6nhh01qhzhd3jbr1gppj8lhkbpl-chhoto-url-7.2.1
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
