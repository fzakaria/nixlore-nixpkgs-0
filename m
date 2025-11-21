From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: fix build, 0.10.3 -> 0.10.5
Date: Fri, 21 Nov 2025 11:01:17 +0000
Message-ID: <463705.c3562515619@nixpkgs.nixlore.dev>
In-Reply-To: <463705@nixpkgs.nixlore.dev>
References: <463705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463705#issuecomment-3562515619
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463705`
Commit: [`1cfc956f8d3fd857efa2b3d0a11e3642aca0bff6`](https://github.com/NixOS/nixpkgs/commit/1cfc956f8d3fd857efa2b3d0a11e3642aca0bff6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cfc956f8d3fd857efa2b3d0a11e3642aca0bff6..pull/463705/head))
Merge: [`b0bd8fe6c7b681ade07a3c99b793c91588f62b80`](https://github.com/NixOS/nixpkgs/commit/b0bd8fe6c7b681ade07a3c99b793c91588f62b80)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19567433212

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463705-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/bikl8q2y5qzxw2vv1wms2lb1v6cch81q-modrinth-app-unwrapped-0.10.5 \
  /nix/store/iymkvq6pqwzy4ygqlx9cdq4n2s6r7fyr-modrinth-app-0.10.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped
