From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] radicle-tui: init at 0.6.0, fetchFromRadicle: init
Date: Fri, 22 Aug 2025 06:18:01 +0000
Message-ID: <435782.c3213172985@nixpkgs.nixlore.dev>
In-Reply-To: <435782@nixpkgs.nixlore.dev>
References: <435782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435782#issuecomment-3213172985
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435782`
Commit: [`04bd70460a061d4b85251c298bf255e183592aa8`](https://github.com/NixOS/nixpkgs/commit/04bd70460a061d4b85251c298bf255e183592aa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04bd70460a061d4b85251c298bf255e183592aa8..pull/435782/head))
Merge: [`41f853c55390c343bd5faf5228a8f25f53f6b955`](https://github.com/NixOS/nixpkgs/commit/41f853c55390c343bd5faf5228a8f25f53f6b955)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17147375412

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435782-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3gvfcs9nv5cbr9i35zh9asa4bpn2p4p0-nixpkgs-manual \
  /nix/store/4dd6j2rigwwaqxxx1wqn8wxd5ydpl1zr-radicle-explorer-0.20.0 \
  /nix/store/kx2pl2k9yqcfqp7z936lqxl6xyyphpvb-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435782-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k2zz8ir84rrvnzfw3y7vcb6alrw81555-nixpkgs-manual \
  /nix/store/skihg52f24yi7zdiqnvnjd3cnhl6fz4z-radicle-explorer-0.20.0 \
  /nix/store/wpdnan47092fmmhrkp7yzm5fwsdzcgmz-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435782-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q8zvagvmw4cfzg3fn6v7zgcs03qzmzx6-nixpkgs-manual \
  /nix/store/3scc0df7y05qs92gm7lfinhbgy5561mv-radicle-explorer-0.20.0 \
  /nix/store/9viq6ndi8d91wq974vijsjjcyvnjm0xa-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- radicle-explorer
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- radicle-explorer
- radicle-tui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- radicle-explorer
- radicle-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- radicle-explorer
- radicle-tui
