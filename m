From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2025.12.2 -> 2026.5.4
Date: Mon, 08 Jun 2026 12:58:30 +0000
Message-ID: <527568.c4649210180@nixpkgs.nixlore.dev>
In-Reply-To: <527568@nixpkgs.nixlore.dev>
References: <527568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527568#issuecomment-4649210180
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527568`
Commit: [`56555753d53f435c399ef11ba40c4e6610f678cc`](https://github.com/NixOS/nixpkgs/commit/56555753d53f435c399ef11ba40c4e6610f678cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56555753d53f435c399ef11ba40c4e6610f678cc..pull/527568/head))
Merge: [`f279c74966ab76477410cc6386a35ee7515a0d79`](https://github.com/NixOS/nixpkgs/commit/f279c74966ab76477410cc6386a35ee7515a0d79)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/27138774828

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527568-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/5pggvkw5l3b4gzsbcr0818q5ql1f0c3h-misskey-2026.5.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527568-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/3pdm3k87pc8jidwqmyriqhw1crq15aaj-misskey-2026.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- misskey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- misskey

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- misskey

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- misskey
