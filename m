From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gdbHostCpuOnly
Date: Thu, 24 Sep 2026 22:19:47 +0000
Message-ID: <467130.c5823171458@nixpkgs.nixlore.dev>
In-Reply-To: <467130@nixpkgs.nixlore.dev>
References: <467130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467130#issuecomment-5823171458
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was referenced from <https://reproducibility.nixos.social/evaluations/2/4975466d3247>.
For nixpkgs 4975466d324710c576dc11ad614684e6bd8cad8e I got the following diffoscope diff.
```
--- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2
+++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check
│   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share
├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share
│ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb
│ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb
│ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python
│ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python
│ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb
│ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb
│ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__
│ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__/FrameDecorator.cpython-314.pyc
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__/FrameDecorator.cpython-314.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │  files sz: 11775
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 13406 bytes)
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__/FrameIterator.cpython-314.pyc
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__/FrameIterator.cpython-314.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │  files sz: 1350
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 1406 bytes)
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │  files sz: 18512
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 19452 bytes)
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__/frames.cpython-314.pyc
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__/frames.cpython-314.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │  files sz: 9443
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 8069 bytes)
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/__pycache__/prompt.cpython-314.pyc
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/__pycache__/prompt.cpython-314.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │  files sz: 4222
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 4728 bytes)
│ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command
│ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 692
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 190 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/explore.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/explore.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 26626
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 30036 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/frame_filters.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/frame_filters.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 15669
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 20281 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/missing_files.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/missing_files.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 9398
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 10354 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/pretty_printers.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/pretty_printers.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 14479
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 14288 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/prompt.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/prompt.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 2010
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 2439 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/type_printers.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/type_printers.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 4325
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 6595 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/unwinders.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/unwinders.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 6416
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 8452 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/command/__pycache__/xmethods.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/command/__pycache__/xmethods.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xce089e6a (Mon Sep  7 00:43:58 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 10002
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 11787 bytes)
│ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function
│ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function
│ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function/__pycache__
│ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function/__pycache__
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xcf089e6a (Mon Sep  7 00:43:59 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 692
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 191 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function/__pycache__/as_string.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function/__pycache__/as_string.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xcf089e6a (Mon Sep  7 00:43:59 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 1069
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 1121 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function/__pycache__/caller_is.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function/__pycache__/caller_is.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xcf089e6a (Mon Sep  7 00:43:59 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 4950
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 6248 bytes)
│ │ │ │ │ │ │   --- /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2/share/gdb/python/gdb/function/__pycache__/strfns.cpython-314.pyc
│ │ │ │ │ │ ├── +++ /nix/store/m250ff605wamc6w35z69gw3lxm6w3bh6-gdb-host-cpu-only-17.2.check/share/gdb/python/gdb/function/__pycache__/strfns.cpython-314.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0x2b0e0d0a
│ │ │ │ │ │ │ │ -moddate:  0xcf089e6a (Mon Sep  7 00:43:59 2026 UTC)
│ │ │ │ │ │ │ │ +moddate:  0xbca1b56a (Thu Sep 24 22:18:36 2026 UTC)
│ │ │ │ │ │ │ │  files sz: 2860
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 4246 bytes)

```
