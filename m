From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-translation-layer: 0-unstable-2025-08-06 -> 0-unstable-2025-09-14
Date: Fri, 12 Sep 2025 08:35:38 +0000
Message-ID: <442288.c3284311005@nixpkgs.nixlore.dev>
In-Reply-To: <442288@nixpkgs.nixlore.dev>
References: <442288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442288#issuecomment-3284311005
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442288`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/17668702518

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- android-translation-layer
- art-standalone

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- android-translation-layer
- art-standalone

---

Error logs: `aarch64-linux`

art-standalone
<pre>      | ^
In file included from art/runtime/entrypoints/quick/quick_entrypoints_enum.h:22,
                 from art/dex2oat/linker/arm64/relative_patcher_arm64.cc:26:
art/runtime/thread.h:1707:5: warning: multi-line comment [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wcomment-Wcomment8;;]
 1707 |     // Pending checkpoint function or null if non-pending. If this checkpoint is set and someone\
      |     ^
In file included from art/runtime/thread-current-inl.h:20,
                 from art/runtime/obj_ptr-inl.h:24,
                 from art/runtime/mirror/array-inl.h:26,
                 from art/dex2oat/linker/arm64/relative_patcher_arm64.cc:30:
art/runtime/thread.h:1707:5: warning: multi-line comment [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wcomment-Wcomment8;;]
 1707 |     // Pending checkpoint function or null if non-pending. If this checkpoint is set and someone\
      |     ^
In file included from art/dex2oat/linker/arm64/relative_patcher_arm64.cc:36:
art/compiler/utils/arm64/assembler_arm64.h:37:10: fatal error: aarch64/disasm-aarch64.h: No such file or directory
   37 | #include &quot;aarch64/disasm-aarch64.h&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [build/core/binary.mk:707: out/host/linux-x86/obj/STATIC_LIBRARIES/libart-dex2oat_intermediates/linker/arm64/relative_patcher_arm64.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
