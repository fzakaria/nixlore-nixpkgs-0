From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] libsoup_3: soup-init: Use libdl instead of gmodule in `soup2_is_loaded`
Date: Sun, 01 Feb 2026 07:20:27 +0000
Message-ID: <485848.c3830519928@nixpkgs.nixlore.dev>
In-Reply-To: <485848@nixpkgs.nixlore.dev>
References: <485848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485848#issuecomment-3830519928
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485848 -p libsoup_3`
Commit: [`fbbd5ee387c963e87157f0a89395a708a4d5f8c6`](https://github.com/NixOS/nixpkgs/commit/fbbd5ee387c963e87157f0a89395a708a4d5f8c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbbd5ee387c963e87157f0a89395a708a4d5f8c6..pull/485848/head))
Merge: [`915e00b0f99f4e5a9c05cf7465345b64b347d00a`](https://github.com/NixOS/nixpkgs/commit/915e00b0f99f4e5a9c05cf7465345b64b347d00a)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/21557541156

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libsoup_3
- libsoup_3.debug (libsoup_3.debug.debug, libsoup_3.debug.dev, libsoup_3.debug.devdoc)
- libsoup_3.dev (libsoup_3.dev.debug, libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.debug, libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libsoup_3
- libsoup_3.debug (libsoup_3.debug.debug, libsoup_3.debug.dev, libsoup_3.debug.devdoc)
- libsoup_3.dev (libsoup_3.dev.debug, libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.debug, libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- libsoup_3
- libsoup_3.dev (libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- libsoup_3
- libsoup_3.dev (libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)
