From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.25.0 -> 1.25.1
Date: Thu, 23 Oct 2025 17:33:30 +0000
Message-ID: <454967.r3371490288@nixpkgs.nixlore.dev>
In-Reply-To: <454967@nixpkgs.nixlore.dev>
References: <454967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454967#pullrequestreview-3371490288
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failed log appears to be temporal one.
```
error: Cannot build '/nix/store/4dwgrncn8a10rxz15yvhcr41bzcfdaib-shogihome-1.25.1-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/81m55adi6fgq0r8spvijjwq35ypchr79-shogihome-1.25.1-npm-deps
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qav04vwwac7zi3gfdknkwvplymnirp0m-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Error: couldn't fetch node_modules/app-builder-bin at https://registry.npmjs.org/app-builder-bin/-/app-builder-bin-5.0.0-alpha.12.tgz: unknown error
       >
       > Caused by:
       >     [23] Failed writing received data to disk/application
       For full logs, run:
         nix log /nix/store/4dwgrncn8a10rxz15yvhcr41bzcfdaib-shogihome-1.25.1-npm-deps.drv
error: Cannot build '/nix/store/ggi1y7wnkppqy4vg7r44wv5wl20ipyiw-shogihome-1.25.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f5y5yjxcwifamgw39qm8y6lgq9yfbis2-shogihome-1.25.1
error: Cannot build '/nix/store/11lmkb32mkafmqgkc1p4fl2cnxr8rxbg-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3qms5axpprsl1zrzaik8xjlcn8bghspj-review-shell
1 package failed to build:
shogihome

error: build log of '/nix/store/ggi1y7wnkppqy4vg7r44wv5wl20ipyiw-shogihome-1.25.1.drv^*' is not available
error: build log of '/nix/store/f5y5yjxcwifamgw39qm8y6lgq9yfbis2-shogihome-1.25.1' is not available
```
When retried, the build completed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454967`
Commit: `742b1d432c3659a0cb76d1ba316cb724b0f32977`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
