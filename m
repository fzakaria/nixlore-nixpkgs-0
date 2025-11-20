From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sentry-cli: 2.58.0 -> 2.58.2, enable tests, modernize
Date: Thu, 20 Nov 2025 17:23:53 +0000
Message-ID: <463522.c3559216601@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522#issuecomment-3559216601
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463522`
Commit: [`492d13d0dab7319560badcd7354baa049e1af61b`](https://github.com/NixOS/nixpkgs/commit/492d13d0dab7319560badcd7354baa049e1af61b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/492d13d0dab7319560badcd7354baa049e1af61b..pull/463522/head))
Merge: [`d41199041b29bfa916e97796d20fb9dd78eef251`](https://github.com/NixOS/nixpkgs/commit/d41199041b29bfa916e97796d20fb9dd78eef251)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19545043831

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463522-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/grh0sxg9yvr010qrkzkrjmq5k6d0jda6-sentry-cli-2.58.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463522-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zqn8rgw35mxbdl6k8w2mvs5kpn45x05c-sentry-cli-2.58.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sentry-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sentry-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sentry-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sentry-cli
