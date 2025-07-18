From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix sandbox build and missing resources on darwin
Date: Fri, 18 Jul 2025 06:05:32 +0000
Message-ID: <426292.c3087091844@nixpkgs.nixlore.dev>
In-Reply-To: <426292@nixpkgs.nixlore.dev>
References: <426292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426292#issuecomment-3087091844
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426292`
Commit: `cdb37ea2b06aa1d3afe591091464301cff40be51`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- shogihome

---

error changed and x86-64-darwin succeeds.
On aarch64-darwin
```
building '/nix/store/h2qjpp5hbafihra6h88izmsy3p7marm5-shogihome-1.24.1-npm-deps.drv'...
error: Cannot build '/nix/store/h2qjpp5hbafihra6h88izmsy3p7marm5-shogihome-1.24.1-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p4cy4kdmw57nsyvgi6pnj1i5xsamqlw0-shogihome-1.24.1-npm-deps
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fh0dk30kfl3nb26x31xsyw6x58qr0wxc-source
       > source root is source
       > Running phase: patchPhase
       > consumeEntire(): ERROR: Input null bytes, won't process
       For full logs, run:
         nix log /nix/store/h2qjpp5hbafihra6h88izmsy3p7marm5-shogihome-1.24.1-npm-deps.drv
error: Cannot build '/nix/store/mpca5pa9dmqzcy4l13qkx16vbwxawl6h-shogihome-1.24.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dnfhim6n6nbwsfrkm2rslbwny6vw6iwz-shogihome-1.24.1
error: Cannot build '/nix/store/l79gs4pd635pqz5fazmxp397jcmq34sp-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v3vz9njf5782js9ghrnphgd0v2gsywcp-review-shell
1 package failed to build:
shogihome

error: build log of '/nix/store/mpca5pa9dmqzcy4l13qkx16vbwxawl6h-shogihome-1.24.1.drv^*' is not available
error: build log of '/nix/store/dnfhim6n6nbwsfrkm2rslbwny6vw6iwz-shogihome-1.24.1' is not available
```
=> Fixed after retry

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426292`
Commit: `cdb37ea2b06aa1d3afe591091464301cff40be51`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome
