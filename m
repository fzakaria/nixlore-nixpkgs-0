From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: 0.4.9 -> 0.4.13
Date: Sat, 07 Feb 2026 09:42:55 +0000
Message-ID: <487885.c3864036761@nixpkgs.nixlore.dev>
In-Reply-To: <487885@nixpkgs.nixlore.dev>
References: <487885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487885#issuecomment-3864036761
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487885`
Commit: [`825a129b835e26c64a6f6b9ff60507ce833f788a`](https://github.com/NixOS/nixpkgs/commit/825a129b835e26c64a6f6b9ff60507ce833f788a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/825a129b835e26c64a6f6b9ff60507ce833f788a..pull/487885/head))
Merge: [`c4ebd93a6b16057860686adb1d9dd30989b69e26`](https://github.com/NixOS/nixpkgs/commit/c4ebd93a6b16057860686adb1d9dd30989b69e26)

Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/21778059616

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- microfetch

---
### `aarch64-linux`

  :x: 1 package failed to build:

- microfetch

---

Error logs: `aarch64-linux`

microfetch
<pre>Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
   Compiling libc v0.2.179
   Compiling microfetch v0.4.13 (/build/source)
error: linking with `/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcompiler_builtins-*.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/rustclvDGfg/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/microfetch-69dd6777f5d9c959&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-nodefaultlibs&quot; &quot;-fuse-ld=mold&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/microfetch_audit_data.o&quot; &quot;-Wl,--undefined=AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: collect2: fatal error: cannot find &#x27;ld&#x27;
          compilation terminated.

error: could not compile `microfetch` (bin &quot;microfetch&quot;) due to 1 previous error</pre>
