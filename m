From: "zoriya" <zoriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: pin `tree-sitter` to 0.24.0
Date: Sat, 30 Aug 2025 23:08:40 +0000
Message-ID: <438719.c3239596622@nixpkgs.nixlore.dev>
In-Reply-To: <438719@nixpkgs.nixlore.dev>
References: <438719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438719#issuecomment-3239596622
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got this runtime error after building with nixpkgs-review:
```
$ ./results/keymap-drawer-x86_64-linux/bin/keymap -h
Traceback (most recent call last):
  File "/nix/store/g38blawan2lr2bvhyrrykqlismwjh5cd-python3.13-keymap-drawer-0.22.1/bin/.keymap-wrapped", line 6, in <module>
    from keymap_drawer.__main__ import main
  File "/nix/store/gc803h08kamxhcakcxvl3f9gf99rf1pk-python3.12-keymap-drawer-0.22.1/lib/python3.12/site-packages/keymap_drawer/__main__.py", line 16, in <module>
    from keymap_drawer.config import Config, DrawConfig
  File "/nix/store/gc803h08kamxhcakcxvl3f9gf99rf1pk-python3.12-keymap-drawer-0.22.1/lib/python3.12/site-packages/keymap_drawer/config.py", line 9, in <module>
    from pydantic import BaseModel, Field
  File "/nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/__init__.py", line 5, in <module>
    from ._migration import getattr_migration
  File "/nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/_migration.py", line 4, in <module>
    from .version import version_short
  File "/nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/version.py", line 5, in <module>
    from pydantic_core import __version__ as __pydantic_core_version__
  File "/nix/store/9kmjr313772zk7kxc23xaqpzpfgnd5bz-python3.12-pydantic-core-2.33.2/lib/python3.12/site-packages/pydantic_core/__init__.py", line 6, in <module>
    from ._pydantic_core import (
    ...<22 lines>...
    )
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
