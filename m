From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Thu, 16 Apr 2026 22:05:08 +0000
Message-ID: <510555.c4263715886@nixpkgs.nixlore.dev>
In-Reply-To: <510555@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#issuecomment-4263715886
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510555`
Commit: [`d7a5e6ffe340312151748c87a1e78b8bb5f78076`](https://github.com/NixOS/nixpkgs/commit/d7a5e6ffe340312151748c87a1e78b8bb5f78076) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7a5e6ffe340312151748c87a1e78b8bb5f78076..pull/510555/head))
Merge: [`1e87589e6dc91eb8a0e654dd8450c9dace41668c`](https://github.com/NixOS/nixpkgs/commit/1e87589e6dc91eb8a0e654dd8450c9dace41668c)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/24528966772

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---

Error logs: `aarch64-linux`

zed-editor
<pre>   Compiling diagnostics v0.1.0 (/build/source/crates/diagnostics)
   Compiling svg_preview v0.1.0 (/build/source/crates/svg_preview)
   Compiling ui_prompt v0.1.0 (/build/source/crates/ui_prompt)
   Compiling install_cli v0.1.0 (/build/source/crates/install_cli)
   Compiling miniprofiler_ui v0.1.0 (/build/source/crates/miniprofiler_ui)
   Compiling language_extension v0.1.0 (/build/source/crates/language_extension)
   Compiling debug_adapter_extension v0.1.0 (/build/source/crates/debug_adapter_extension)
   Compiling theme_extension v0.1.0 (/build/source/crates/theme_extension)
   Compiling zlog_settings v0.1.0 (/build/source/crates/zlog_settings)
    Finished `release` profile [optimized + debuginfo] target(s) in 37m 13s
error: creating test list failed

Caused by:
  for `zed::bin/zed`, command `/build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674 --list --format terse` exited with exit code 127
  --- stdout:

  --- stderr:
  /build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674: error while loading shared libraries: libwebrtc.so: cannot open shared object file: No such file or directory

  ---</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- zed-editor
- zed-editor.remote_server
