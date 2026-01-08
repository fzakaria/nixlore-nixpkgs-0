From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] radicle-httpd: 0.20.0 -> 0.22.0, modernize, adopt
Date: Thu, 08 Jan 2026 16:32:14 +0000
Message-ID: <476850.c3724680034@nixpkgs.nixlore.dev>
In-Reply-To: <476850@nixpkgs.nixlore.dev>
References: <476850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476850#issuecomment-3724680034
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476850 -a radicle-httpd.tests`
Commit: [`4cbc4ab9c8f16c608cd6582737712012d90a4b62`](https://github.com/NixOS/nixpkgs/commit/4cbc4ab9c8f16c608cd6582737712012d90a4b62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cbc4ab9c8f16c608cd6582737712012d90a4b62..pull/476850/head))
Merge: [`f9d42ab474d5f33898331875f511dbe30f6cc8bd`](https://github.com/NixOS/nixpkgs/commit/f9d42ab474d5f33898331875f511dbe30f6cc8bd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20823173486

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ghdryn59hlazjyk50bkkwdfjpv4zdcwl-radicle-explorer-0.22.0 \
  /nix/store/c1z5f6c1121kbfngrnrxm8h04z73dgmv-radicle-httpd-0.22.0 \
  /nix/store/5bbv0d96sp7sip474wmbf0vdljk5d6na-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476850-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vxcgpsyxaqb0n94acnqvq5qa0ca3vwpp-radicle-explorer-0.22.0 \
  /nix/store/h0r13k9gd1apdm11w2yb3p22f8xiyrrf-radicle-httpd-0.22.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476850-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/znv1zhwmz7p6rhfhwdwpznkkzvml62ys-radicle-explorer-0.22.0 \
  /nix/store/bsqkppidn3khpbkzrnw0kcy4xq8wlw0w-radicle-httpd-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476850-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9sn9v4q8cs6xjnw9dajv2kcs1b5c5p1d-radicle-explorer-0.22.0 \
  /nix/store/lxiv3dyjl5a86nagrjyxyrwjy7njahdm-radicle-httpd-0.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
