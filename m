From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-fido2prf: fix darwin build by patching hardcoded Homebrew paths
Date: Sat, 16 May 2026 16:56:51 +0000
Message-ID: <520963.r4303976261@nixpkgs.nixlore.dev>
In-Reply-To: <520963@nixpkgs.nixlore.dev>
References: <520963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520963#pullrequestreview-4303976261
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520963`
Commit: `91aac5dc9169fa98ee934984de14c64bd2d0f59f`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- age-plugin-fido2prf
```
[nix-shell:~/.cache/nixpkgs-review/pr-520963]$ ls results/age-plugin-fido2prf-aarch64-darwin/bin/age-plugin-fido2prf --version
ls (GNU coreutils) 9.10
Packaged by https://nixos.org
Copyright (C) 2026 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Written by Richard M. Stallman and David MacKenzie.
```
Running with `--help` also works and produces reasonably looking output.

Reviewed-by: gefla <gefla@users.noreply.github.com>
