From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: guard CUDA-related `meta.problems` behind `cudaSupport`
Date: Fri, 06 Nov 2026 01:12:05 +0000
Message-ID: <583831.c6673934444@nixpkgs.nixlore.dev>
In-Reply-To: <583831@nixpkgs.nixlore.dev>
References: <583831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583831#issuecomment-6673934444
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583831`
Commit: `87904c9464107ce6063d0930507b14c632578761`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xla
```
┃ error: build of resolved derivation '/nix/store/k3a93qp1hzz6hm06krry7741x3y8piii-xla-0-unstable-2026-02-21-deps.tar.drv' failed
┃ error: hash mismatch in fixed-output derivation '/nix/store/k3a93qp1hzz6hm06krry7741x3y8piii-xla-0-unstable-2026-02-21-deps.tar.drv':
┃          specified: sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=
┃             got:    sha256-q3GWoWkgGYAEqREX/SJ5lM/RqcUC/eJsCgIA6kIM6vg=
```
