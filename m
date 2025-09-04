From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: 2.0.1 -> 2.0.2
Date: Thu, 04 Sep 2025 12:30:26 +0000
Message-ID: <440136.c3253473708@nixpkgs.nixlore.dev>
In-Reply-To: <440136@nixpkgs.nixlore.dev>
References: <440136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440136#issuecomment-3253473708
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440136`
Commit: [`7dd0c47b4b0c3353ad19f241fcaf13f965a57d23`](https://github.com/NixOS/nixpkgs/commit/7dd0c47b4b0c3353ad19f241fcaf13f965a57d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dd0c47b4b0c3353ad19f241fcaf13f965a57d23..pull/440136/head))
Merge: [`124d8dcefca7e7da0f242529b7566e15d49f3756`](https://github.com/NixOS/nixpkgs/commit/124d8dcefca7e7da0f242529b7566e15d49f3756)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17463519826

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440136-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cid3adrkn7bwyla04jipjbikvk07ll0c-hyfetch-2.0.2 \
  /nix/store/fm9j9i1bjni5icbmj99l4a40czyac3ni-hyfetch-2.0.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440136-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2wdqa1v8i919p6bcihg1fs185gn9771y-hyfetch-2.0.2 \
  /nix/store/zjl8mk24jmddb1bcbkk9kqz2wrpfkldd-hyfetch-2.0.2-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440136-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mi9v918z9wv0wb6si69sg8b3gmkfqm2-hyfetch-2.0.2 \
  /nix/store/wvjrlfsh44kb543sh4kffa0bhhd1zr14-hyfetch-2.0.2-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440136-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x9zfyh1b3gydg96mr9577hw32zpwi4qv-hyfetch-2.0.2 \
  /nix/store/mr4fysc9lnxdv5digdx7a8a6yv45z54h-hyfetch-2.0.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man
