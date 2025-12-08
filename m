From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-12-07
Date: Mon, 08 Dec 2025 21:23:09 +0000
Message-ID: <468860.c3629061998@nixpkgs.nixlore.dev>
In-Reply-To: <468860@nixpkgs.nixlore.dev>
References: <468860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468860#issuecomment-3629061998
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468860 --package vimPlugins`
Commit: `f0b87009aaa0011beb4a49362d0aaf1bf94a8951`

---
### `x86_64-linux`

  :white_check_mark: 2206 packages built:

---
### `aarch64-linux`

  :white_check_mark: 2203 packages built:

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.deoplete-go

  :white_check_mark: 2201 packages built:

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.deoplete-go

  :white_check_mark: 2202 packages built:

---

  vimPlugins.deoplete-go logs
```
structuredAttrs is enabled
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/a0absia53shcwlgx2agig99kfq1lgxzb-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
/nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson /nix/var/nix/builds/nix-50013-3886459138/source
Traceback (most recent call last):
  File "/nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson/setup.py", line 2, in <module>
    from setuptools import setup, Extension
ModuleNotFoundError: No module named 'setuptools'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson/setup.py", line 4, in <module>
    from distutils.core import setup, Extension
ModuleNotFoundError: No module named 'distutils'
```
