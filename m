From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: 1.2 -> 1.3
Date: Sat, 10 Oct 2026 16:10:08 +0000
Message-ID: <571301.c6099523001@nixpkgs.nixlore.dev>
In-Reply-To: <571301@nixpkgs.nixlore.dev>
References: <571301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571301#issuecomment-6099523001
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571301`
Commit: `9d4d260d0d675cc441b37a53e664e9c79f540e5d`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- redisinsight

  :x: 15 packages failed to build:

- dart_frog_cli
- dart_frog_cli.pubcache
- gitlab
- gitlab-ee
- jaspr_cli
- jaspr_cli.pubcache
- mono_repo
- mono_repo.pubcache
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- tuliprox
- webdev
- webdev.pubcache

  :white_check_mark: 64 packages built:

- adw-gtk3
- ags
- bazarr
- bitfocus-companion
- bitwarden-desktop
- caelestia-cli
- caelestia-cli.dist
- caelestia-shell
- cosmic-settings-daemon
- cosmic-settings-daemon.debug
- dart (dart-source)
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- fvm
- fvm.pubcache
- gitbutler
- homer
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- misskey
- muon
- muon.man
- n8n
- pana
- pana.pubcache
- paperless-ngx
- paperless-ngx.dist
- peertube
- peertube.cli
- peertube.runner
- protoc-gen-dart
- protoc-gen-dart.pubcache
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist
- quarkdown
- quarto
- quartoMinimal
- r2modman
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- samurai
- serverpod_cli
- serverpod_cli.pubcache
- shopware-cli
- unsure
- unsure.pubcache
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- voicevox
- vscode-runner
- vscode-runner.pubcache
- xcalib
- zammad

---

Error logs: `x86_64-linux`

dart_frog_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/l7089whs9yzijv4rkcghj1va45ary60s-source
source root is source/packages/dart_frog_cli
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

jaspr_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/289hnn056izfa6bb58pa1rm3jqykarfl-source
source root is source/packages/jaspr_cli
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

mono_repo
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/f314rh41s9g3xgvazkc4fz9jfakiczwq-source
source root is source/mono_repo
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

rstudio
<pre>In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/string:58,
                 from /build/source/src/cpp/session/modules/chat/ChatSlots.hpp:19,
                 from /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:16:
In member function &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size_type std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size() const [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27;,
    inlined from &#x27;bool std::operator==(const __cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;&amp;, const _CharT*) [with _CharT = char; _Traits = char_traits&lt;char&gt;; _Alloc = allocator&lt;char&gt;]&#x27; at /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:4120:24,
    inlined from &#x27;testing::AssertionResult testing::internal::CmpHelperEQ(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1394:11,
    inlined from &#x27;static testing::AssertionResult testing::internal::EqHelper::Compare(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]; typename std::enable_if&lt;((! std::is_integral&lt;_Tp&gt;::value) || (! std::is_pointer&lt;_T2&gt;::value))&gt;::type* &lt;anonymous&gt; = 0]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1413:64,
    inlined from &#x27;virtual void {anonymous}::ChatSlots_ListsOnlyVerifyingSlots_Test::TestBody()&#x27; at /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:312:4:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:1189:19: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
 1189 |         size_type __sz = _M_string_length;
      |                   ^~~~
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5016: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1647: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

rstudio-server
<pre>In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/string:58,
                 from /build/source/src/cpp/session/modules/chat/ChatSlots.hpp:19,
                 from /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:16:
In member function &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size_type std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size() const [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27;,
    inlined from &#x27;bool std::operator==(const __cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;&amp;, const _CharT*) [with _CharT = char; _Traits = char_traits&lt;char&gt;; _Alloc = allocator&lt;char&gt;]&#x27; at /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:4120:24,
    inlined from &#x27;testing::AssertionResult testing::internal::CmpHelperEQ(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1394:11,
    inlined from &#x27;static testing::AssertionResult testing::internal::EqHelper::Compare(const char*, const char*, const T1&amp;, const T2&amp;) [with T1 = std::__cxx11::basic_string&lt;char&gt;; T2 = char [6]; typename std::enable_if&lt;((! std::is_integral&lt;_Tp&gt;::value) || (! std::is_pointer&lt;_T2&gt;::value))&gt;::type* &lt;anonymous&gt; = 0]&#x27; at /build/source/build/_deps/gtest-src/googletest/include/gtest/gtest.h:1413:64,
    inlined from &#x27;virtual void {anonymous}::ChatSlots_ListsOnlyVerifyingSlots_Test::TestBody()&#x27; at /build/source/src/cpp/session/modules/chat/ChatSlotsTests.cpp:312:4:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/basic_string.h:1189:19: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
 1189 |         size_type __sz = _M_string_length;
      |                   ^~~~
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5041: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1743: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 5m 17s
[parse exception: duplicate export name (at 0:23366)]
Fatal: error parsing wasm (try --debug for more info)
2026-10-10T14:46:04.097111Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/vkw6p1xnh7xxyp0byk9888ln68rzqnkq-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-7ca7451630ae03bd_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-10-10T14:46:04.099016Z ERROR error from build pipeline</pre>

webdev
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s39nc1p2ijs78f7f78wci9hlmky3lcj1-source
source root is source/webdev
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>
