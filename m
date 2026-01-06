From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.5.3 -> 6.5.4
Date: Tue, 06 Jan 2026 14:58:28 +0000
Message-ID: <477449.c3715025324@nixpkgs.nixlore.dev>
In-Reply-To: <477449@nixpkgs.nixlore.dev>
References: <477449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477449#issuecomment-3715025324
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477449 -a chhoto-url.tests`
Commit: [`3df77e5bab01d57eb9d91aaacd7189f5d6f601b5`](https://github.com/NixOS/nixpkgs/commit/3df77e5bab01d57eb9d91aaacd7189f5d6f601b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3df77e5bab01d57eb9d91aaacd7189f5d6f601b5..pull/477449/head))
Merge: [`4773acf86e1699c4d249382db441f147bc55a106`](https://github.com/NixOS/nixpkgs/commit/4773acf86e1699c4d249382db441f147bc55a106)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20751146295

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8f3gp15dvcjr6cy8832j8s4sgg2cxmdp-chhoto-url-6.5.4 \
  /nix/store/mp7jcypmmna9d2fjkjmr5z32xzw2pxq7-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rpgh976fgpldxmihpp02l0fvyvclavmh-chhoto-url-6.5.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477449-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mfghi5drv3zwqh9dacxmkl5xnp80nlrd-chhoto-url-6.5.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qci0v6z1mhr0mwh9d2ss38wlcyg17f66-chhoto-url-6.5.4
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

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
