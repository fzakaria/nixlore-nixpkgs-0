From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.5.5 -> 6.5.8
Date: Mon, 09 Feb 2026 17:31:51 +0000
Message-ID: <488731.c3872984664@nixpkgs.nixlore.dev>
In-Reply-To: <488731@nixpkgs.nixlore.dev>
References: <488731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488731#issuecomment-3872984664
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488731 -a chhoto-url.tests`
Commit: [`ed2b48ca7487c3fbee3556604c4cf9ee31665cd9`](https://github.com/NixOS/nixpkgs/commit/ed2b48ca7487c3fbee3556604c4cf9ee31665cd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed2b48ca7487c3fbee3556604c4cf9ee31665cd9..pull/488731/head))
Merge: [`f179bbc2fa603306b0fe5903bfb776eb4d92aeae`](https://github.com/NixOS/nixpkgs/commit/f179bbc2fa603306b0fe5903bfb776eb4d92aeae)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21833746592

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488731-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1wgzc7i8c0idyyd7vgpydxabvhgrz8xr-chhoto-url-6.5.8 \
  /nix/store/mxl7y55kacwv6rvwlgmk36iv2363qyxj-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488731-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cs19qr1xnsk0k6861akymnzc05qinyjm-chhoto-url-6.5.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488731-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mkhmb7wsq7r6sx9dryq7p99bcakfna31-chhoto-url-6.5.8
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
