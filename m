From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] olivetin-3k: init at 3000.11.3, olivetin: update `gen` hash, refactor
Date: Sat, 21 Mar 2026 00:26:28 +0000
Message-ID: <501767.c4101601153@nixpkgs.nixlore.dev>
In-Reply-To: <501767@nixpkgs.nixlore.dev>
References: <501767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501767#issuecomment-4101601153
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501767 -a olivetin-3k.tests`
Commit: [`b4107262c62f0bb6a942dfe75a07dcffe64480fb`](https://github.com/NixOS/nixpkgs/commit/b4107262c62f0bb6a942dfe75a07dcffe64480fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4107262c62f0bb6a942dfe75a07dcffe64480fb..pull/501767/head))
Merge: [`73b2767c744d1b392c258ff6803037d2c1bd2b50`](https://github.com/NixOS/nixpkgs/commit/73b2767c744d1b392c258ff6803037d2c1bd2b50)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23367801598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501767-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m436dzsvg5g2mwpwqiysbkxq62vkiw8n-olivetin-3000.11.3 \
  /nix/store/kc40i8anv5sliw7f4fywsihhkzx6gfjf-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501767-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w4xnmcpmfx0ilf1jf0zcq1w9yvjdg7s3-olivetin-3000.11.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501767-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4yfgnp9xr5sfdfa5iz044h2b33l99h03-olivetin-3000.11.3
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- olivetin-3k
- olivetin-3k.tests.olivetin

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- olivetin

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin
