From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.8 -> 6.5.9
Date: Thu, 12 Mar 2026 16:44:39 +0000
Message-ID: <499305.c4048275414@nixpkgs.nixlore.dev>
In-Reply-To: <499305@nixpkgs.nixlore.dev>
References: <499305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499305#issuecomment-4048275414
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499305 -a chhoto-url.tests`
Commit: [`9b7e39323fc9acc019ae421bd8e6cd631a82b409`](https://github.com/NixOS/nixpkgs/commit/9b7e39323fc9acc019ae421bd8e6cd631a82b409) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b7e39323fc9acc019ae421bd8e6cd631a82b409..pull/499305/head))
Merge: [`21268aed87dfb1e967effc39724eb3f42979e6b4`](https://github.com/NixOS/nixpkgs/commit/21268aed87dfb1e967effc39724eb3f42979e6b4)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23012920395

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499305-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j25kfi0skmr304iq2hahydf10lp4bqrg-chhoto-url-6.5.9 \
  /nix/store/pryh76pbfpwnig1rlwgn74j7hjzysp0s-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499305-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1nrxsink0h7jswbkwpy9wsfbhi8w3z8b-chhoto-url-6.5.9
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

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
