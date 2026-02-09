From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lux-lua: fix darwin build
Date: Mon, 09 Feb 2026 23:18:45 +0000
Message-ID: <488884.c3874386971@nixpkgs.nixlore.dev>
In-Reply-To: <488884@nixpkgs.nixlore.dev>
References: <488884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488884#issuecomment-3874386971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488884`
Commit: `9a5ad951497287b0181599b6ae0c2a1abd5e8a31`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

---

Error logs: `aarch64-darwin`

lua51Packages.lux-lua
<pre>            &quot;_luaopen_base&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::ha037126e4d502312 in lux_lua.lux_lua.b53cc3b1889ec50c-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>

luaPackages.lux-lua
<pre>                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
                mlua::state::raw::RawLua::create_async_callback::h19ba9a3bc7da2517 in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::hb231f6a6db6a1dfb in lux_lua.lux_lua.cdd5d50dd2ff751-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>

lua53Packages.lux-lua
<pre>            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
            &quot;_luaopen_utf8&quot;, referenced from:
                mlua::state::Lua::new::h1b71e4a421827417 in lux_lua.lux_lua.dbb5665795197364-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>

lua54Packages.lux-lua
<pre>            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
            &quot;_luaopen_utf8&quot;, referenced from:
                mlua::state::Lua::new::h27304e65b5de1e2c in lux_lua.lux_lua.57bd81f3a7c7bf4e-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>

lua55Packages.lux-lua
<pre>            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
            &quot;_luaopen_utf8&quot;, referenced from:
                mlua::state::Lua::new::hd97f87a4fd07ad3a in lux_lua.lux_lua.4600d02057b4d85d-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>

luajitPackages.lux-lua
<pre>            &quot;_luaopen_io&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_jit&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_math&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_os&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_package&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_string&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
            &quot;_luaopen_table&quot;, referenced from:
                mlua::state::Lua::new::h1ea10f1595a63819 in lux_lua.lux_lua.c92607faebebc0d0-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `lux-lua` (lib) due to 1 previous error
cargo build failed</pre>
