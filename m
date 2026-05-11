From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_36: init at 1.36.0+k3s1
Date: Mon, 11 May 2026 14:07:46 +0000
Message-ID: <517968.c4421466195@nixpkgs.nixlore.dev>
In-Reply-To: <517968@nixpkgs.nixlore.dev>
References: <517968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517968#issuecomment-4421466195
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517968`
Commit: [`f8c890b551bdf04367798cf45e400453d88bd1c9`](https://github.com/NixOS/nixpkgs/commit/f8c890b551bdf04367798cf45e400453d88bd1c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8c890b551bdf04367798cf45e400453d88bd1c9..pull/517968/head))
Merge: [`07c65ae14c574612532bd4d1afd2d8085d806202`](https://github.com/NixOS/nixpkgs/commit/07c65ae14c574612532bd4d1afd2d8085d806202)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/25674459924

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517968-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/aay61fk9gqaqnxv6nqdsmbfb01abzr55-k3s-1.36.0+k3s1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517968-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/qdxw8fhs1cr83ispkza3s3ir5dyxcvmg-k3s-1.36.0+k3s1
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- k3s_1_36

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- k3s_1_36
