From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: de-vendor libssh2
Date: Mon, 14 Sep 2026 20:01:00 +0000
Message-ID: <563308.c5670014739@nixpkgs.nixlore.dev>
In-Reply-To: <563308@nixpkgs.nixlore.dev>
References: <563308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563308#issuecomment-5670014739
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563308`
Commit: [`c5a3b4fb26ace55d6ef07543f7ebe516b04042b5`](https://github.com/NixOS/nixpkgs/commit/c5a3b4fb26ace55d6ef07543f7ebe516b04042b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5a3b4fb26ace55d6ef07543f7ebe516b04042b5..pull/563308/head))
Merge: [`a30fd1296f935191a365e6315057066f7c5a4ffb`](https://github.com/NixOS/nixpkgs/commit/a30fd1296f935191a365e6315057066f7c5a4ffb)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/34888463175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/bmzai5lvcynw8k7gkdfldkw28cxygs18-zellij-unwrapped-0.45.1 \
  /nix/store/0i67kmnpm8mkrabkqclmacf7qc63whwg-zellij-0.45.1 \
  /nix/store/zy4z45xdnz2b482j75qi9hbzvw9qsv0l-zmate-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/2b4p86fbgns3y3lzkrzk3f46vpklv7im-zmate-0.3.2 \
  /nix/store/pd92542mcg4mbxy7wivl0wd3fna8d6lg-zellij-unwrapped-0.45.1 \
  /nix/store/87z4ji551lplnai8s9zmf978dz3v0gf3-zellij-0.45.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/ifcjkpijc9ixx76frsifd1020yza5qbg-zellij-unwrapped-0.45.1 \
  /nix/store/awnz05pn7f0qsq640j2fb04q8cv18qa6-zellij-0.45.1 \
  /nix/store/bq6ys5kp6fl83fdmmkf7d794j3bqzn5b-zmate-0.3.2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- zellij-unwrapped
- zmate
- zellij

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- zellij-unwrapped
- zellij
- zmate

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- zellij
- zellij-unwrapped
- zmate
