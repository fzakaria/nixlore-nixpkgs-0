From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-12-07
Date: Mon, 08 Dec 2025 22:18:33 +0000
Message-ID: <468860.c3629239181@nixpkgs.nixlore.dev>
In-Reply-To: <468860@nixpkgs.nixlore.dev>
References: <468860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468860#issuecomment-3629239181
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vimPlugins.deoplete-go logs
> structuredAttrs is enabled Sourcing vim-command-check-hook.sh Using vimCommandCheckHook Sourcing neovim-require-check-hook.sh Using neovimRequireCheckHook Running phase: unpackPhase @nix {"action":"setPhase","phase":"unpackPhase"} unpacking source archive /nix/store/a0absia53shcwlgx2agig99kfq1lgxzb-source source root is source Running phase: patchPhase @nix {"action":"setPhase","phase":"patchPhase"} Running phase: updateAutotoolsGnuConfigScriptsPhase @nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"} Running phase: configurePhase @nix {"action":"setPhase","phase":"configurePhase"} Running phase: buildPhase @nix {"action":"setPhase","phase":"buildPhase"} /nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson /nix/var/nix/builds/nix-50013-3886459138/source Traceback (most recent call last): File "/nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson/setup.py", line 2, in from setuptools import setup, Extension ModuleNotFoundError: No module named 'setuptools'
> 
> During handling of the above exception, another exception occurred:
> 
> Traceback (most recent call last): File "/nix/var/nix/builds/nix-50013-3886459138/source/rplugin/python3/deoplete/ujson/setup.py", line 4, in from distutils.core import setup, Extension ModuleNotFoundError: No module named 'distutils'

I saw that plugin failing randomly too... it looked like we haven't touched that plugin in years so I'm not sure what python change is affecting it.
