From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] olivetin-3k: init at 3000.11.3, olivetin: update `gen` hash, refactor
Date: Tue, 10 Mar 2026 19:40:20 +0000
Message-ID: <498611.c4033973675@nixpkgs.nixlore.dev>
In-Reply-To: <498611@nixpkgs.nixlore.dev>
References: <498611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498611#issuecomment-4033973675
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498611 -a olivetin-3k.tests`
Commit: [`9e93a2a039968a7be7f6649456232887a661901b`](https://github.com/NixOS/nixpkgs/commit/9e93a2a039968a7be7f6649456232887a661901b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e93a2a039968a7be7f6649456232887a661901b..pull/498611/head))
Merge: [`be45dc3bd77b500fa1c958ed3f3641d5e9f17042`](https://github.com/NixOS/nixpkgs/commit/be45dc3bd77b500fa1c958ed3f3641d5e9f17042)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22920725554

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6xzyn6q0xxzxsmaqz2yq5liwgp0jap9z-olivetin-3000.11.2 \
  /nix/store/jdy3snxqvy8v4km5ylcv0xl9c71iw12p-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498611-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2763g9chg5xbnyqqq39g45pzm6g7jph5-olivetin-3000.11.2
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

  :x: 1 package failed to build:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin
