From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-unception: fix on darwin
Date: Wed, 06 Aug 2025 20:29:36 +0000
Message-ID: <431568.c3161507898@nixpkgs.nixlore.dev>
In-Reply-To: <431568@nixpkgs.nixlore.dev>
References: <431568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431568#issuecomment-3161507898
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting those on nix-community's builder, so also try there

Seemed to build for me there, too.

build log
```bash
1 khaneliman@darwin01 ~/nixpkgs (git)-[master] % nix-build -A vimPlugins.nvim-unception
this derivation will be built:
  /nix/store/8i16w9ppimpkkyp8rsfbyihv8w57xlc3-vimplugin-nvim-unception-2025-04-04.drv
building '/nix/store/8i16w9ppimpkkyp8rsfbyihv8w57xlc3-vimplugin-nvim-unception-2025-04-04.drv'...
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/waw4sv6rv1l3zpjm8vmra9wbrdild3k0-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
no Makefile or custom checkPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
Executing vimPluginGenTags
Building help tags
Finished executing vimPluginGenTags
checking for references to /private/tmp/nix-build-vimplugin-nvim-unception-2025-04-04.drv-0/ in /nix/store/168pdn9lzjvqpb48910b2h4whf2yh7z6-vimplugin-nvim-unception-2025-04-04...
patching script interpreter paths in /nix/store/168pdn9lzjvqpb48910b2h4whf2yh7z6-vimplugin-nvim-unception-2025-04-04
Running phase: vimCommandCheckHook
Executing vimCommandCheckHook
Running phase: neovimRequireCheckHook
Executing neovimRequireCheckHook
nvimRequireCheck is empty; entering discovery mode
Running module discovery in source directory...
lua/server/server.lua
lua/server/server_functions.lua
lua/common/common_functions.lua
lua/unception.lua
lua/client/client.lua
Discovered modules: server.server server.server_functions common.common_functions unception client.client
Starting require checks
Attempting to require module: server.server
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: server.server
Attempting to require module: server.server_functions
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: server.server_functions
Attempting to require module: common.common_functions
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: common.common_functions
Attempting to require module: unception
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: unception
client.client is in list of modules to not check. Skipping...

======================================================
Require check succeeded for the following modules:
  - server.server
  - server.server_functions
  - common.common_functions
  - unception
All lua modules were checked.
======================================================
/nix/store/168pdn9lzjvqpb48910b2h4whf2yh7z6-vimplugin-nvim-unception-2025-04-04
```
