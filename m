From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-argparse: skip broken tests
Date: Wed, 05 Aug 2026 15:04:51 +0000
Message-ID: <548843.c5193503720@nixpkgs.nixlore.dev>
In-Reply-To: <548843@nixpkgs.nixlore.dev>
References: <548843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548843#issuecomment-5193503720
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More thorough test results. The three failures are dependency failures that also fail without this change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command
```sh
nixpkgs-review \
  --additional-package python313.pkgs.typed-argparse \
  --additional-package python313Packages.typed-argparse \
  --additional-package pythonInterpreters.python314.pkgs.typed-argparse \
  --additional-package python315FreeThreading.pkgs.typed-argparse \
  --additional-package python3Minimal.pkgs.typed-argparse \
  --additional-package python313FreeThreading.pkgs.typed-argparse \
  --additional-package python314FreeThreading.pkgs.typed-argparse \
  --additional-package python314Packages.typed-argparse \
  --additional-package python3.pkgs.typed-argparse \
  --additional-package python312.pkgs.typed-argparse \
  --additional-package pypy3Packages.typed-argparse \
  --additional-package pythonInterpreters.python315.pkgs.typed-argparse \
  --additional-package pypy311Packages.typed-argparse \
  --additional-package python315Packages.typed-argparse \
  --additional-package pythonInterpreters.pypy311_prebuilt.pkgs.typed-argparse \
  --additional-package pythonInterpreters.pypy310.pkgs.typed-argparse \
  --additional-package pythonInterpreters.python312.pkgs.typed-argparse \
  --additional-package python311Packages.typed-argparse \
  --additional-package pypy310Packages.typed-argparse \
  --additional-package python3Packages.typed-argparse \
  --additional-package pypy311.pkgs.typed-argparse \
  --additional-package pythonInterpreters.python313.pkgs.typed-argparse \
  --additional-package pypy310.pkgs.typed-argparse \
  --additional-package pythonInterpreters.python311.pkgs.typed-argparse \
  --additional-package python315.pkgs.typed-argparse \
  --additional-package pythonInterpreters.pypy311.pkgs.typed-argparse \
  --additional-package python314.pkgs.typed-argparse \
  --additional-package pythonInterpreters.python3Minimal.pkgs.typed-argparse \
  --additional-package python311.pkgs.typed-argparse \
  --additional-package python312Packages.typed-argparse \
  --additional-package pythonInterpreters.pypy310_prebuilt.pkgs.typed-argparse
```
Commit: `1dddec2571b7ab9f03d63a31c29e5ddef9a7526a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- pypy310.pkgs.typed-argparse (pypy310Packages.typed-argparse, pythonInterpreters.pypy310.pkgs.typed-argparse)
- python3Minimal.pkgs.typed-argparse (pythonInterpreters.python3Minimal.pkgs.typed-argparse)
- pythonInterpreters.pypy310_prebuilt.pkgs.typed-argparse

  :white_check_mark: 10 packages built:

- pypy311.pkgs.typed-argparse (pypy311Packages.typed-argparse, pypy3Packages.typed-argparse, pythonInterpreters.pypy311.pkgs.typed-argparse)
- python3.pkgs.typed-argparse (python314.pkgs.typed-argparse, python314Packages.typed-argparse, python3Packages.typed-argparse, pythonInterpreters.python314.pkgs.typed-argparse)
- python311.pkgs.typed-argparse (python311Packages.typed-argparse, pythonInterpreters.python311.pkgs.typed-argparse)
- python312.pkgs.typed-argparse (python312Packages.typed-argparse, pythonInterpreters.python312.pkgs.typed-argparse)
- python313.pkgs.typed-argparse (python313Packages.typed-argparse, pythonInterpreters.python313.pkgs.typed-argparse)
- python313FreeThreading.pkgs.typed-argparse
- python314FreeThreading.pkgs.typed-argparse
- python315.pkgs.typed-argparse (python315Packages.typed-argparse, pythonInterpreters.python315.pkgs.typed-argparse)
- python315FreeThreading.pkgs.typed-argparse
- pythonInterpreters.pypy311_prebuilt.pkgs.typed-argparse

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- pypy310.pkgs.typed-argparse (pypy310Packages.typed-argparse, pythonInterpreters.pypy310.pkgs.typed-argparse)
- python3Minimal.pkgs.typed-argparse (pythonInterpreters.python3Minimal.pkgs.typed-argparse)
- pythonInterpreters.pypy310_prebuilt.pkgs.typed-argparse

  :white_check_mark: 10 packages built:

- pypy311.pkgs.typed-argparse (pypy311Packages.typed-argparse, pypy3Packages.typed-argparse, pythonInterpreters.pypy311.pkgs.typed-argparse)
- python3.pkgs.typed-argparse (python314.pkgs.typed-argparse, python314Packages.typed-argparse, python3Packages.typed-argparse, pythonInterpreters.python314.pkgs.typed-argparse)
- python311.pkgs.typed-argparse (python311Packages.typed-argparse, pythonInterpreters.python311.pkgs.typed-argparse)
- python312.pkgs.typed-argparse (python312Packages.typed-argparse, pythonInterpreters.python312.pkgs.typed-argparse)
- python313.pkgs.typed-argparse (python313Packages.typed-argparse, pythonInterpreters.python313.pkgs.typed-argparse)
- python313FreeThreading.pkgs.typed-argparse
- python314FreeThreading.pkgs.typed-argparse
- python315.pkgs.typed-argparse (python315Packages.typed-argparse, pythonInterpreters.python315.pkgs.typed-argparse)
- python315FreeThreading.pkgs.typed-argparse
- pythonInterpreters.pypy311_prebuilt.pkgs.typed-argparse
