From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.fzy: simplify checkPhase
Date: Wed, 28 Jan 2026 20:43:07 +0000
Message-ID: <484846.c3813837243@nixpkgs.nixlore.dev>
In-Reply-To: <484846@nixpkgs.nixlore.dev>
References: <484846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484846#issuecomment-3813837243
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484846`
Commit: `68f8ff969159bd5ca8bc526eccdd3b87af02ddf7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lua55Packages.fzy

  :white_check_mark: 17 packages built:

- lua51Packages.fzy
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- luaPackages.fzy (lua52Packages.fzy)
- lua53Packages.fzy
- lua54Packages.fzy
- luajitPackages.fzy
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua55Packages.fzy
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

  :white_check_mark: 5 packages built:

- lua51Packages.fzy
- luaPackages.fzy (lua52Packages.fzy)
- lua53Packages.fzy
- lua54Packages.fzy
- luajitPackages.fzy

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua55Packages.fzy
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

  :white_check_mark: 5 packages built:

- lua51Packages.fzy
- luaPackages.fzy (lua52Packages.fzy)
- lua53Packages.fzy
- lua54Packages.fzy
- luajitPackages.fzy

---

Error logs: `aarch64-linux`

lua51Packages.rocks-nvim
<pre>Expected:
(table: 0x6ffa35f64f70) {
 *[arch] = &#x27;linux-x86_64&#x27;
  [external_deps_dirs] = {
    [1] = &#x27;/some/path&#x27; }
  [lua_version] = &#x27;5.1&#x27;
  [rocks_trees] = {
    [1] = {
      [name] = &#x27;rocks.nvim&#x27;
      [root] = &#x27;/build/nvim.nixbld/UrNdpV/4&#x27; } } }
stack traceback:
        [C]: in function &#x27;throw&#x27;
        ...7926-lua5.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
        ...ua5.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
        spec/luarocks_config_spec.lua:24: in function &lt;spec/luarocks_config_spec.lua:4&gt;

stack traceback:
        ...i4r-lua5.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...i4r-lua5.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]</pre>

luajitPackages.rocks-nvim
<pre>Expected:
(table: 0x33590c28d650) {
 *[arch] = &#x27;linux-x86_64&#x27;
  [external_deps_dirs] = {
    [1] = &#x27;/some/path&#x27; }
  [lua_version] = &#x27;5.1&#x27;
  [rocks_trees] = {
    [1] = {
      [name] = &#x27;rocks.nvim&#x27;
      [root] = &#x27;/build/nvim.nixbld/yxTDHU/4&#x27; } } }
stack traceback:
        [C]: in function &#x27;throw&#x27;
        ...9-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
        ...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
        spec/luarocks_config_spec.lua:24: in function &lt;spec/luarocks_config_spec.lua:4&gt;

stack traceback:
        ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]</pre>

---

Error logs: `aarch64-darwin`

lua51Packages.rocks-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/3qkchzlq5adapgx5qv3ms0mjp7s9q1bc-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
●●</pre>

luajitPackages.rocks-nvim
<pre>Expected:
(table: 0x0101493b50) {
 *[arch] = &#x27;linux-x86_64&#x27;
  [external_deps_dirs] = {
    [1] = &#x27;/some/path&#x27; }
  [lua_version] = &#x27;5.1&#x27;
  [rocks_trees] = {
    [1] = {
      [name] = &#x27;rocks.nvim&#x27;
      [root] = &#x27;/nix/var/nix/builds/nix-42640-2362973744/nvim._nixbld1/dMhBs7/4&#x27; } } }
stack traceback:
        [C]: in function &#x27;throw&#x27;
        ...2-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
        ...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
        spec/luarocks_config_spec.lua:24: in function &lt;spec/luarocks_config_spec.lua:4&gt;

stack traceback:
        ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]</pre>
