From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zipline: 4.3.0 -> 4.3.1
Date: Tue, 09 Sep 2025 17:18:06 +0000
Message-ID: <441515.c3271619743@nixpkgs.nixlore.dev>
In-Reply-To: <441515@nixpkgs.nixlore.dev>
References: <441515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441515#issuecomment-3271619743
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441515 -a zipline.tests`
Commit: [`4cfb1f0de6712941d6cde2a8c9c3a454cdaaa19c`](https://github.com/NixOS/nixpkgs/commit/4cfb1f0de6712941d6cde2a8c9c3a454cdaaa19c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cfb1f0de6712941d6cde2a8c9c3a454cdaaa19c..pull/441515/head))
Merge: [`f99f70fc9876cffcbbce97d8de62f3bddf9a561a`](https://github.com/NixOS/nixpkgs/commit/f99f70fc9876cffcbbce97d8de62f3bddf9a561a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17590150921

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441515-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2m750rg74vxvjh4vq0l5x0flb0diy08v-zipline-4.3.1 \
  /nix/store/ij0z71ch22dc6al09za0vxqx8hawxqz8-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441515-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vd0ah5ilkc5072nb5a1wyj5lkyvdbz6g-zipline-4.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
