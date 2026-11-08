From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add fuse3
Date: Sun, 08 Nov 2026 02:10:07 +0000
Message-ID: <545238.c6716008901@nixpkgs.nixlore.dev>
In-Reply-To: <545238@nixpkgs.nixlore.dev>
References: <545238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545238#issuecomment-6716008901
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545238`
Commit: `da0b8de1946c5820a3786a18a7fb6e90b637beb1`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- redu

  ✅ 7 packages built:

- restic
- resticprofile
- backrest
- restique
- prometheus-restic-exporter
- restic-browser
- deja-dup

---

redu
<pre>   Compiling simplelog v0.12.2
   Compiling rpassword v7.5.4
   Compiling ratatui-widgets v0.3.2
   Compiling ratatui-crossterm v0.1.2
   Compiling chrono v0.4.45
   Compiling humansize v2.1.3
   Compiling rand v0.10.3
   Compiling ratatui-macros v0.7.2
   Compiling ratatui v0.30.2
   Compiling directories v6.0.0
   Compiling redu v0.2.16 (/build/source)
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-m64&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-*.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lsqlite3&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcTpHLlH/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/redu-6cbfb19779d8554a&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-nodefaultlibs&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/redu_audit_data.o&quot; &quot;-Wl,-u,AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `redu` (bin &quot;redu&quot;) due to 1 previous error</pre>
