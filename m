From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages: remove unneeded build inputs hack
Date: Fri, 27 Feb 2026 14:20:43 +0000
Message-ID: <494598.c3973210958@nixpkgs.nixlore.dev>
In-Reply-To: <494598@nixpkgs.nixlore.dev>
References: <494598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494598#issuecomment-3973210958
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494598`
Commit: `e675b0f006efd7db77e20467bd4e95a85481baa5`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- lua51Packages.nfd
- lua55Packages.lua-rtoml
- lua55Packages.tiktoken_core
- luajitPackages.nfd
- olympus
- olympus-unwrapped

  :white_check_mark: 89 packages built:

- lua51Packages.lrexlib-gnu
- lua51Packages.lua-cmsgpack
- lua51Packages.lua-rtoml
- lua51Packages.lusc_luv
- lua51Packages.luv
- lua51Packages.orgmode
- lua51Packages.papis-nvim
- lua51Packages.rapidjson
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.sqlite
- lua51Packages.teal-language-server
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- luaPackages.lua-cmsgpack (lua52Packages.lua-cmsgpack)
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.lusc_luv (lua52Packages.lusc_luv)
- luaPackages.luv (lua52Packages.luv)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.rapidjson (lua52Packages.rapidjson)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- lua53Packages.lrexlib-gnu
- lua53Packages.lua-cmsgpack
- lua53Packages.lua-rtoml
- lua53Packages.lusc_luv
- lua53Packages.luv
- lua53Packages.papis-nvim
- lua53Packages.rapidjson
- lua53Packages.rest-nvim
- lua53Packages.sqlite
- lua53Packages.teal-language-server
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua53Packages.tree-sitter-http
- lua54Packages.lrexlib-gnu
- lua54Packages.lua-cmsgpack
- lua54Packages.lua-rtoml
- lua54Packages.lusc_luv
- lua54Packages.luv
- lua54Packages.rapidjson
- lua54Packages.rest-nvim
- lua54Packages.teal-language-server
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua54Packages.tree-sitter-http
- lua55Packages.lrexlib-gnu
- lua55Packages.lua-cmsgpack
- lua55Packages.lusc_luv
- lua55Packages.luv
- lua55Packages.rapidjson
- lua55Packages.toml-edit
- lua55Packages.tree-sitter-http
- luajitPackages.lua-rtoml
- luajitPackages.lusc_luv
- luajitPackages.luv
- luajitPackages.orgmode
- luajitPackages.papis-nvim
- luajitPackages.rapidjson
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.sqlite
- luajitPackages.teal-language-server
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

---

Error logs: `x86_64-linux`

lua51Packages.nfd
<pre>
nfd scm-1 depends on lua ~&gt; 5.1 (5.1-1 provided by VM: success)
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/include src/nfd_common.c -o nfd_common_zenity.o
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/include src/nfd_zenity.c -o nfd_zenity.o
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/include lua/nfd_wrap_lua.c -o nfd_wrap_lua_zenity.o
gcc -shared -L/nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/lib nfd_common_zenity.o nfd_zenity.o nfd_wrap_lua_zenity.o -o nfd_zenity.so
cp nfd*.so /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1/nfd-scm-1-rocks/nfd/scm-1/lib
No existing manifest. Attempting to rebuild...
nfd scm-1 is now installed in /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1 (license: zlib)

Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1
shrinking /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1/lib/lua/5.1/nfd.so
checking for references to /build/ in /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1...
patching script interpreter paths in /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1
stripping (with command strip and flags -S -p) in  /nix/store/n8n65gr13mf53m308da9g5wi7lrfrbr0-lua5.1-nfd-scm-1/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1765: busted: command not found</pre>

lua55Packages.lua-rtoml
<pre>Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

lua-rtoml 0.2-0 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

lua-rtoml 0.2-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
lua-rtoml 0.2-0 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)
error: the package &#x27;lua-rtoml&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

lua55Packages.tiktoken_core
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

tiktoken_core 0.2.5-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)
warning: `/build/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;tiktoken_core&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

luajitPackages.nfd
<pre>
nfd scm-1 depends on lua ~&gt; 5.1 (5.1-1 provided by VM: success)
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/include/luajit-2.1 src/nfd_common.c -o nfd_common_zenity.o
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/include/luajit-2.1 src/nfd_zenity.c -o nfd_zenity.o
gcc -c -O2 -fPIC -Isrc/include -I/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/include/luajit-2.1 lua/nfd_wrap_lua.c -o nfd_wrap_lua_zenity.o
gcc -shared -L/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/lib nfd_common_zenity.o nfd_zenity.o nfd_wrap_lua_zenity.o -o nfd_zenity.so
cp nfd*.so /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1/nfd-scm-1-rocks/nfd/scm-1/lib
No existing manifest. Attempting to rebuild...
nfd scm-1 is now installed in /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1 (license: zlib)

Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1
shrinking /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1/lib/lua/5.1/nfd.so
checking for references to /build/ in /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1...
patching script interpreter paths in /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1
stripping (with command strip and flags -S -p) in  /nix/store/ivxsdn33ky0jgklwfwha6f256ynvkqp4-luajit2.1-nfd-scm-1/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1765: busted: command not found</pre>
