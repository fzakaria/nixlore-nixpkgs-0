From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Tue, 29 Jul 2025 15:18:37 +0000
Message-ID: <429368.c3133006254@nixpkgs.nixlore.dev>
In-Reply-To: <429368@nixpkgs.nixlore.dev>
References: <429368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429368#issuecomment-3133006254
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429368`
Commit: [`b6639d9b3ea548d66cc87f5a9dca4fd89f5cfe6f`](https://github.com/NixOS/nixpkgs/commit/b6639d9b3ea548d66cc87f5a9dca4fd89f5cfe6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6639d9b3ea548d66cc87f5a9dca4fd89f5cfe6f..pull/429368/head))
Merge: [`0800265893ef709b23609994ecf33d66989f52b1`](https://github.com/NixOS/nixpkgs/commit/0800265893ef709b23609994ecf33d66989f52b1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16600015302

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429368-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6xf64cshgfwchf3n1cxm5pacmgkbzj35-go-httpbin-2.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429368-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zk5i31dsd5alvmx44isjxxa84s740n8g-go-httpbin-2.18.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429368-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q7ls45jhfw0rghlkd2aww0vq9x06bdzx-go-httpbin-2.18.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin
