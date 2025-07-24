From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.2.10 -> 6.2.11
Date: Thu, 24 Jul 2025 15:45:48 +0000
Message-ID: <428089.c3113974638@nixpkgs.nixlore.dev>
In-Reply-To: <428089@nixpkgs.nixlore.dev>
References: <428089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428089#issuecomment-3113974638
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428089`
Commit: [`962f4e9fe87dc6f02ed4d43d220daee0313a8e28`](https://github.com/NixOS/nixpkgs/commit/962f4e9fe87dc6f02ed4d43d220daee0313a8e28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/962f4e9fe87dc6f02ed4d43d220daee0313a8e28..pull/428089/head))
Merge: [`1f8a254e1636600151a396f6f771f97b0e18eaa7`](https://github.com/NixOS/nixpkgs/commit/1f8a254e1636600151a396f6f771f97b0e18eaa7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16501211059

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428089-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xva879w9prnsz0nfq65vh59sr0nhr949-chhoto-url-6.2.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428089-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fa3bhj54n361v6xg44jfrxkpb5bxfvps-chhoto-url-6.2.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428089-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v8k8rlbxmxclyxb3qc03wq8dlazj2rqf-chhoto-url-6.2.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
