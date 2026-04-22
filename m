From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaeger: init at 2.17.0
Date: Wed, 22 Apr 2026 20:22:51 +0000
Message-ID: <512257.c4299691719@nixpkgs.nixlore.dev>
In-Reply-To: <512257@nixpkgs.nixlore.dev>
References: <512257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512257#issuecomment-4299691719
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512257`
Commit: [`2e8a64a5a16b9df2e003e46ac822362bb26bf4cc`](https://github.com/NixOS/nixpkgs/commit/2e8a64a5a16b9df2e003e46ac822362bb26bf4cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e8a64a5a16b9df2e003e46ac822362bb26bf4cc..pull/512257/head))
Merge: [`6effc1b5ab5097abedbb969e81f4c9ea0eb09fd1`](https://github.com/NixOS/nixpkgs/commit/6effc1b5ab5097abedbb969e81f4c9ea0eb09fd1)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/24799740958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512257-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/l3i6ilxhah3kgwblhcizkwp4qgl3rg7q-jaeger-2.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512257-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/1n1s0xjg9mlwam5pkk9l4fr457qx9wgw-jaeger-2.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512257-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/jf173wcqi8y31s0blj98vcbv3ibniwk8-jaeger-2.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512257-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/bvmhwdwx0fys3s18bddk6hz562vrgfhy-jaeger-2.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jaeger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jaeger

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jaeger

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jaeger
