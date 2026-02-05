From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks-build-rust-mlua: 0.2.5-1 -> 0.2.7-1
Date: Thu, 05 Feb 2026 17:22:31 +0000
Message-ID: <487352.c3855064043@nixpkgs.nixlore.dev>
In-Reply-To: <487352@nixpkgs.nixlore.dev>
References: <487352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487352#issuecomment-3855064043
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487352`
Commit: `def772531ba37c3ece12b7de88db7dca4907f840`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lua55Packages.lua-rtoml
- lua55Packages.tiktoken_core
- lua55Packages.toml-edit

  :white_check_mark: 33 packages built:

- lua51Packages.lua-rtoml
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.lua-rtoml
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.lua-rtoml
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua55Packages.luarocks-build-rust-mlua
- luajitPackages.lua-rtoml
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- lua55Packages.lua-rtoml
- lua55Packages.tiktoken_core
- lua55Packages.toml-edit

  :white_check_mark: 33 packages built:

- lua51Packages.lua-rtoml
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.lua-rtoml
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.lua-rtoml
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua55Packages.luarocks-build-rust-mlua
- luajitPackages.lua-rtoml
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lua55Packages.tiktoken_core
- lua55Packages.toml-edit

  :white_check_mark: 28 packages built:

- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua55Packages.luarocks-build-rust-mlua
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

---

Error logs: `x86_64-linux`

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

lua55Packages.toml-edit
<pre>Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

toml-edit 0.6.1-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

toml-edit 0.6.1-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
warning: `/build/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;toml-edit-lua&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

---

Error logs: `aarch64-linux`

lua55Packages.lua-rtoml
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

lua-rtoml 0.2-0 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

lua-rtoml 0.2-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
lua-rtoml 0.2-0 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)
error: the package &#x27;lua-rtoml&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

lua55Packages.tiktoken_core
<pre>Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

tiktoken_core 0.2.5-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)
warning: `/build/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;tiktoken_core&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

lua55Packages.toml-edit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

toml-edit 0.6.1-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

toml-edit 0.6.1-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
warning: `/build/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;toml-edit-lua&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

---

Error logs: `aarch64-darwin`

lua55Packages.tiktoken_core
<pre>Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-96813-3095667108/source/Cargo.lock and /nix/var/nix/builds/nix-96813-3095667108/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

tiktoken_core 0.2.5-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
tiktoken_core 0.2.5-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)
warning: `/nix/var/nix/builds/nix-96813-3095667108/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;tiktoken_core&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>

lua55Packages.toml-edit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-96981-2819503012/source/Cargo.lock and /nix/var/nix/builds/nix-96981-2819503012/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

toml-edit 0.6.1-1 depends on luarocks-build-rust-mlua (0.2.7-1 installed: success)

toml-edit 0.6.1-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
warning: `/nix/var/nix/builds/nix-96981-2819503012/source/.cargo/config` is deprecated in favor of `config.toml`
  |
  = help: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: the package &#x27;toml-edit-lua&#x27; does not contain this feature: lua55
help: there are similarly named features: lua51, lua52, lua53, lua54, luajit

Error: Build error: Failed building.</pre>
