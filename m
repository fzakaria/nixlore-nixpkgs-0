From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nurl: 0.3.13 -> 0.4.0; nix-init: 0.3.2 -> 0.3.3
Date: Fri, 06 Feb 2026 22:37:04 +0000
Message-ID: <487687.c3862890276@nixpkgs.nixlore.dev>
In-Reply-To: <487687@nixpkgs.nixlore.dev>
References: <487687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487687#issuecomment-3862890276
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failing builds are already failing on master

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487687`
Commit: `2a1df220ea792b0a31dff0ca9b026d0573254693`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lua55Packages.luarocks-nix
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 17 packages built:

- gclient2nix
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.lix_2_93.nix-init
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-init
- nurl
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- swiftpm2nix (swiftPackages.swiftpm2nix)
- vimPluginsUpdater

---

Error logs: `x86_64-linux`

lua55Packages.luarocks-nix
<pre>unpacking source archive /nix/store/1ba5p2ls8ra9d13c5h8jp207lhmn3pk5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
configure flags: --prefix=/nix/store/y0rk8jycr9jrfg4g8ia2x473y5bbhhj9-luarocks-nix-0-unstable-2024-05-31

Configuring LuaRocks version 3.11.0...

Lua interpreter not found in $PATH
You may want to use the flags --with-lua, --with-lua-bin and/or --lua-version
Run ./configure --help for details.

configure failed.
</pre>
