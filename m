From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Tue, 03 Mar 2026 22:44:21 +0000
Message-ID: <481765.c3994021085@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-3994021085
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481765 -p gnulib -p gnutls -p findutils -p coreutils -p gss`
Commit: [`36c0b815a233d34b7a1e5404394f3db82c6ae618`](https://github.com/NixOS/nixpkgs/commit/36c0b815a233d34b7a1e5404394f3db82c6ae618) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c0b815a233d34b7a1e5404394f3db82c6ae618..pull/481765/head))
Merge: [`1f36765e4360e572886387fb1c9b7d8130738ff4`](https://github.com/NixOS/nixpkgs/commit/1f36765e4360e572886387fb1c9b7d8130738ff4)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/22640544198

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gss

  :white_check_mark: 12 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

  :white_check_mark: 6 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

  :white_check_mark: 2 packages built:

- coreutils
- coreutils.info (coreutils.info.info)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

  :white_check_mark: 5 packages built:

- coreutils
- coreutils.info (coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
