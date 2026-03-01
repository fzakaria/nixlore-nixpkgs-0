From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-tui: 0.6.0 -> 0.7.0, fix tests
Date: Sun, 01 Mar 2026 15:06:13 +0000
Message-ID: <495528.c3980203024@nixpkgs.nixlore.dev>
In-Reply-To: <495528@nixpkgs.nixlore.dev>
References: <495528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495528#issuecomment-3980203024
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495528`
Commit: [`c1c0d726a47ada248da48726a1d923f1e747f22e`](https://github.com/NixOS/nixpkgs/commit/c1c0d726a47ada248da48726a1d923f1e747f22e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1c0d726a47ada248da48726a1d923f1e747f22e..pull/495528/head))
Merge: [`5a0418db5d94c51039390f6cd008a35126d2240d`](https://github.com/NixOS/nixpkgs/commit/5a0418db5d94c51039390f6cd008a35126d2240d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22545851499

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495528-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w5binh9a74s2x492fzfi5x467gy97xy9-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495528-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jd4ky20kd1wr9xbq5x9jlwh4pfss3kwm-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495528-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6b4wjhv5niav36ldpwzb3vv3wa1fm3p2-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-tui
