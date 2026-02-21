From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Sat, 21 Feb 2026 22:07:27 +0000
Message-ID: <492814.c3939583191@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3939583191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492814`
Commit: `d73a3b2875aff836d2788121566a9119ef7a0b86`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- envoy
- perf_data_converter
- pomerium

  :white_check_mark: 33 packages built:

- anytype
- anytype-heart
- bant
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- protoc-gen-js
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- verible
- veridian
- xla

---
### `aarch64-linux`

  :x: 1 package failed to build:

- perf_data_converter

  :white_check_mark: 34 packages built:

- anytype
- anytype-heart
- bant
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- pomerium
- protoc-gen-js
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- verible
- veridian

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- protoc-gen-js

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- protoc-gen-js
- verible
- xla

---

Error logs: `x86_64-linux`

perf_data_converter
<pre>                 from external/abseil-cpp~/absl/flags/reflection.h:29:
external/abseil-cpp~/absl/container/internal/container_memory.h: In function &#x27;void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)&#x27;:
external/abseil-cpp~/absl/container/internal/container_memory.h:66:27: error: &#x27;uintptr_t&#x27; does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
external/abseil-cpp~/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 4.917s, Critical Path: 2.54s
INFO: 838 processes: 599 internal, 239 linux-sandbox.
ERROR: Build did NOT complete successfully
//src:intervalmap_test                                                NO STATUS
//src:perf_data_converter_test                                        NO STATUS
//src:perf_to_profile_lib_test                                        NO STATUS
//src:perf_data_handler_test                                    FAILED TO BUILD

Executed 0 out of 4 tests: 1 fails to build and 3 were skipped.
</pre>

---

Error logs: `aarch64-linux`

perf_data_converter
<pre>                 from external/abseil-cpp~/absl/flags/reflection.h:29:
external/abseil-cpp~/absl/container/internal/container_memory.h: In function &#x27;void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)&#x27;:
external/abseil-cpp~/absl/container/internal/container_memory.h:66:27: error: &#x27;uintptr_t&#x27; does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
external/abseil-cpp~/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 32.363s, Critical Path: 11.33s
INFO: 1572 processes: 646 internal, 926 linux-sandbox.
ERROR: Build did NOT complete successfully
//src:perf_data_converter_test                                        NO STATUS
//src:perf_to_profile_lib_test                                        NO STATUS
//src:perf_data_handler_test                                    FAILED TO BUILD
//src:intervalmap_test                                                   PASSED in 0.0s

Executed 1 out of 4 tests: 1 test passes, 1 fails to build and 2 were skipped.
</pre>

---

Error logs: `x86_64-darwin`

protoc-gen-js
<pre>In file included from external/com_google_absl/absl/base/nullability.h:153:
In file included from external/com_google_absl/absl/base/internal/nullability_impl.h:22:
external/com_google_absl/absl/meta/type_traits.h:511:36: warning: builtin __is_trivially_relocatable is deprecated; use __builtin_is_cpp_trivially_relocatable instead [-Wdeprecated-builtins]
  511 |     : std::integral_constant&lt;bool, __is_trivially_relocatable(T)&gt; {};
      |                                    ^
In file included from external/com_google_absl/absl/strings/escaping.cc:15:
In file included from external/com_google_absl/absl/strings/escaping.h:32:
In file included from external/com_google_absl/absl/strings/str_join.h:59:
In file included from external/com_google_absl/absl/strings/internal/str_join_internal.h:43:
In file included from external/com_google_absl/absl/strings/str_cat.h:108:
external/com_google_absl/absl/strings/numbers.h:27:10: error: module com_google_absl//absl/strings:strings does not depend on a module exporting &#x27;tmmintrin.h&#x27;
   27 | #include &lt;tmmintrin.h&gt;
      |          ^
1 warning and 1 error generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 40.244s, Critical Path: 1.62s
INFO: 1158 processes: 1027 internal, 131 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
</pre>

---

Error logs: `aarch64-darwin`

protoc-gen-js
<pre>ERROR: /nix/var/nix/builds/nix-58768-3729406321/output/external/com_google_protobuf/third_party/utf8_range/BUILD.bazel:32:11: Compiling third_party/utf8_range/utf8_range.c failed: (Exit 1): cc_wrapper.sh failed: error executing CppCompile command (from target @@com_google_protobuf//third_party/utf8_range:utf8_range) external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -Wunused-but-set-parameter -Wno-free-nonheap-object -fcolor-diagnostics ... (remaining 61 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
In file included from external/com_google_protobuf/third_party/utf8_range/utf8_range.c:18:
external/com_google_protobuf/third_party/utf8_range/utf8_range.h:4:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
    4 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:20:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
   20 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:21:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stdint.h&#x27;
   21 | #include &lt;stdint.h&gt;
      |          ^
3 errors generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 5.286s, Critical Path: 1.11s
INFO: 838 processes: 832 internal, 6 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
</pre>

verible
<pre>//verible/verilog/tools/lint:verilog-syntax-lexer-fail_test           NO STATUS
//verible/verilog/tools/lint:void-cast-allrules_test                  NO STATUS
//verible/verilog/tools/lint:void-cast-defaultrules_test              NO STATUS
//verible/verilog/tools/lint:void-cast-minusrule_test                 NO STATUS
//verible/verilog/tools/lint:void-cast-onerule_test                   NO STATUS
//verible/verilog/tools/lint:void-cast-syntax_test                    NO STATUS
//verible/verilog/tools/ls:autoexpand_test                            NO STATUS
//verible/verilog/tools/ls:lsp-parse-buffer_test                      NO STATUS
//verible/verilog/tools/ls:symbol-table-handler_test                  NO STATUS
//verible/verilog/tools/ls:verible-verilog-ls_test                    NO STATUS
//verible/verilog/tools/ls:verilog-language-server_test               NO STATUS
//verible/verilog/tools/obfuscator:obfuscate_test                     NO STATUS
//verible/verilog/tools/preprocessor:verilog-preprocessor_test        NO STATUS
//verible/verilog/tools/project:project-tool_test                     NO STATUS
//verible/verilog/tools/syntax:verilog-syntax_test                    NO STATUS
//verible/verilog/transform:obfuscate_test                            NO STATUS
//verible/verilog/transform:strip-comments_test                       NO STATUS

Executed 0 out of 608 tests: 608 were skipped.
</pre>
