From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Tue, 03 Nov 2026 08:20:40 +0000
Message-ID: <573917.c6598779170@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#issuecomment-6598779170
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573917`
Commit: `f2cb9651a19c59e40f11878bfda401f2385bfb19`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tlrender
- djv

  ✅ 7 packages built:

- clickhouse-cpp
- lunasvg
- nixpkgs-manual
- pkgConfigCheckHook
- hyperhdr
- vtm
- feather-tk

---

tlrender
<pre>/build/source/bin/tlplay/App.cpp: In member function &#x27;virtual void tl::play::App::run()&#x27;:
/build/source/bin/tlplay/App.cpp:135:45: warning: &#x27;std::filesystem::__cxx11::path std::filesystem::__cxx11::u8path(const _Source&amp;) [with _Source = std::__cxx11::basic_string&lt;char&gt;; _Require = path; _CharT = char]&#x27; is deprecated: use &#x27;path((const char8_t*)&amp;*source)&#x27; instead [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  135 |                 open(std::filesystem::u8path(input));
      |                      ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
In file included from /nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0/include/c++/16.2.0/filesystem:55,
                 from /nix/store/sbaakpy6xqqnpx2krvysdv5qi4fw3dmx-nlohmann_json-3.12.0/include/nlohmann/detail/meta/std_fs.hpp:22,
                 from /nix/store/sbaakpy6xqqnpx2krvysdv5qi4fw3dmx-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:30,
                 from /nix/store/sbaakpy6xqqnpx2krvysdv5qi4fw3dmx-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:14,
                 from /nix/store/sbaakpy6xqqnpx2krvysdv5qi4fw3dmx-nlohmann_json-3.12.0/include/nlohmann/json.hpp:34,
                 from /build/source/lib/tlCore/Time.h:12,
                 from /build/source/lib/tlTimeline/TimeUnits.h:7,
                 from /build/source/bin/tlplay/App.h:7,
                 from /build/source/bin/tlplay/App.cpp:5:
/nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0/include/c++/16.2.0/bits/fs_path.h:847:5: note: declared here
  847 |     u8path(const _Source&amp; __source)
      |     ^~~~~~
make[2]: *** [bin/tlplay/CMakeFiles/tlplay.dir/build.make:121: bin/tlplay/CMakeFiles/tlplay.dir/FilesModel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:690: bin/tlplay/CMakeFiles/tlplay.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
