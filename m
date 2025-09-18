From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.3.1 -> 6.3.2
Date: Thu, 18 Sep 2025 12:32:10 +0000
Message-ID: <444014.c3307204482@nixpkgs.nixlore.dev>
In-Reply-To: <444014@nixpkgs.nixlore.dev>
References: <444014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444014#issuecomment-3307204482
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444014 -a chhoto-url.tests`
Commit: [`74d6305abbcf1fa95a883b9b8254a2b2d996c41a`](https://github.com/NixOS/nixpkgs/commit/74d6305abbcf1fa95a883b9b8254a2b2d996c41a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74d6305abbcf1fa95a883b9b8254a2b2d996c41a..pull/444014/head))
Merge: [`39604f420f1210530dce81043ed8516b56c77d5b`](https://github.com/NixOS/nixpkgs/commit/39604f420f1210530dce81043ed8516b56c77d5b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17828373190

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444014-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xql33s8dcqpylbvlazvrzvqvzpjn4v4f-chhoto-url-6.3.2 \
  /nix/store/ivn60qknsz1w65i5zyfqlzwn4nj46l8k-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444014-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3ybimlmcjq9w8g9ipi2rqlas09mk74xn-chhoto-url-6.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444014-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gfy6j7kzz2bdgrqrc6s3m3k4s832aaak-chhoto-url-6.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444014-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sjv88cbcapi3bwaj0gzc6whrzk86i7xi-chhoto-url-6.3.2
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
