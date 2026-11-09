From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 04:23:30 +0000
Message-ID: <585253.c6732192770@nixpkgs.nixlore.dev>
In-Reply-To: <585253@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#issuecomment-6732192770
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585253 --tests`
Commit: `3f89af62754d20e22f7523a66e7d8c2599f5db6f`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tlrender
- djv

  ✅ 10 tests built:

- pkgConfigCheckHook.tests.check-module-dev-output
- pkgConfigCheckHook.tests.check-modules-no-structured-attrs
- pkgConfigCheckHook.tests.check-propagated-requires
- pkgConfigCheckHook.tests.dont-check-version
- pkgConfigCheckHook.tests.fail-empty-modules
- pkgConfigCheckHook.tests.fail-missing-module
- pkgConfigCheckHook.tests.fail-version-mismatch
- lunasvg.tests.cmake-config (pkgConfigCheckHook.tests.lunasvg.tests.cmake-config)
- pkgConfigCheckHook.tests.check-module
- pkgConfigCheckHook.tests.check-modules

  ✅ 6 packages built:

- lunasvg (pkgConfigCheckHook.tests.lunasvg)
- pkgConfigCheckHook
- clickhouse-cpp
- vtm
- hyperhdr
- feather-tk

---

tlrender
<pre>      /nix/store/m8nf976pg7752xpl2f60kcjcdz854gd2-feather-tk-0.4.0/include/feather-tk/ui/Action.h:60:40:
         60 |         static std::shared_ptr&lt;Action&gt; create(
            |                                        ^~~~~~
      • candidate expects 3 arguments, 2 provided
    • candidate 7: &#x27;static std::shared_ptr&lt;feather_tk::Action&gt; feather_tk::Action::create(const std::string&amp;, feather_tk::Key, int, const std::function&lt;void(bool)&gt;&amp;)&#x27;
      /nix/store/m8nf976pg7752xpl2f60kcjcdz854gd2-feather-tk-0.4.0/include/feather-tk/ui/Action.h:65:40:
         65 |         static std::shared_ptr&lt;Action&gt; create(
            |                                        ^~~~~~
      • candidate expects 4 arguments, 2 provided
    • candidate 8: &#x27;static std::shared_ptr&lt;feather_tk::Action&gt; feather_tk::Action::create(const std::string&amp;, const std::string&amp;, feather_tk::Key, int, const std::function&lt;void(bool)&gt;&amp;)&#x27;
      /nix/store/m8nf976pg7752xpl2f60kcjcdz854gd2-feather-tk-0.4.0/include/feather-tk/ui/Action.h:71:40:
         71 |         static std::shared_ptr&lt;Action&gt; create(
            |                                        ^~~~~~
      • candidate expects 5 arguments, 2 provided
[ 97%] Building CXX object bin/tlplay/CMakeFiles/tlplay.dir/TabBar.cpp.o
make[2]: *** [bin/tlplay/CMakeFiles/tlplay.dir/build.make:121: bin/tlplay/CMakeFiles/tlplay.dir/FilesModel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [bin/tlplay/CMakeFiles/tlplay.dir/build.make:149: bin/tlplay/CMakeFiles/tlplay.dir/MenuBar.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:690: bin/tlplay/CMakeFiles/tlplay.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
