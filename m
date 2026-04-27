From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idescriptor: 0.2.0 -> 0.5.0
Date: Mon, 27 Apr 2026 11:25:01 +0000
Message-ID: <513978.c4326559876@nixpkgs.nixlore.dev>
In-Reply-To: <513978@nixpkgs.nixlore.dev>
References: <513978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513978#issuecomment-4326559876
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513978`
Commit: [`20f79496247d721dc1dffbe3a4a278093195947f`](https://github.com/NixOS/nixpkgs/commit/20f79496247d721dc1dffbe3a4a278093195947f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20f79496247d721dc1dffbe3a4a278093195947f..pull/513978/head))
Merge: [`f0d46f4308bd326963f1b5bfd8d3cdfc4c2d3d1a`](https://github.com/NixOS/nixpkgs/commit/f0d46f4308bd326963f1b5bfd8d3cdfc4c2d3d1a)

Logs: https://github.com/amadejkastelic/nixpkgs-review-gha/actions/runs/24991617299

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- idescriptor

---
### `aarch64-linux`

  :x: 1 package failed to build:

- idescriptor

---

Error logs: `aarch64-linux`

idescriptor
<pre>     |                      ---------------------------------- arguments to this function are incorrect
 100 |             conn.handle(),
 101 |             b&quot;main\0&quot;.as_ptr() as *const i8,
     |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `*const u8`, found `*const i8`
     |
     = note: expected raw pointer `*const u8`
                found raw pointer `*const i8`
note: function defined here
    --&gt; /build/source/build/cargo/rust_2a2b5/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-c773549f7dc001fe/out/bindgen.rs:2644:12
     |
2644 |     pub fn sqlite3_deserialize(
     |            ^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0308`.
warning: idescriptor_rust_codebase@0.1.0: Could not open /nix/store/sp1xlmzf32zi635v27qlbpdf2793dzlj-qtbase-6.11.0/lib/libQt6QuickControls2.prl file to read libraries to link: No such file or directory (os error 2)
warning: idescriptor_rust_codebase@0.1.0: Could not open /nix/store/sp1xlmzf32zi635v27qlbpdf2793dzlj-qtbase-6.11.0/lib/libQt6Qml.prl file to read libraries to link: No such file or directory (os error 2)
error: could not compile `idescriptor_rust_codebase` (lib) due to 1 previous error
make[2]: *** [CMakeFiles/_cargo-build_idescriptor_rust_codebase.dir/build.make:70: CMakeFiles/_cargo-build_idescriptor_rust_codebase] Error 101
make[1]: *** [CMakeFiles/Makefile2:292: CMakeFiles/_cargo-build_idescriptor_rust_codebase.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
