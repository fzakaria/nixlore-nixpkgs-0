From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzim: 9.3.0 -> 9.5.0
Date: Thu, 19 Feb 2026 17:46:06 +0000
Message-ID: <492158.c3928842888@nixpkgs.nixlore.dev>
In-Reply-To: <492158@nixpkgs.nixlore.dev>
References: <492158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492158#issuecomment-3928842888
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492158`
Commit: `8e45822a8a67da1869287cdc6397380cb0cdf1a5`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kiwix
- kiwix-tools
- libkiwix
- zim-tools

  :white_check_mark: 6 packages built:

- goldendict-ng
- libzim
- libzim-glib
- libzim-glib.dev
- slobdict
- web-archives

---

Error logs: `x86_64-linux`

libkiwix
<pre>[17/81] Compiling C++ object test/i18n.p/i18n.cpp.o
[18/81] Compiling C++ object src/libkiwix.so.14.0.0.p/libxml_dumper.cpp.o
[19/81] Compiling C++ object test/manager.p/manager.cpp.o
[20/81] Compiling C++ object test/name_mapper.p/name_mapper.cpp.o
[21/81] Compiling C++ object src/libkiwix.so.14.0.0.p/library_dumper.cpp.o
[22/81] Compiling C++ object test/stringTools.p/stringTools.cpp.o
[23/81] Compiling C++ object test/server_helper.p/server_helper.cpp.o
[24/81] Compiling C++ object src/libkiwix.so.14.0.0.p/downloader.cpp.o
[25/81] Compiling C++ object src/libkiwix.so.14.0.0.p/server.cpp.o
[26/81] Compiling C++ object test/pathTools.p/pathTools.cpp.o
[27/81] Compiling C++ object test/lrucache.p/lrucache.cpp.o
[28/81] Compiling C++ object src/libkiwix.so.14.0.0.p/opds_dumper.cpp.o
[29/81] Compiling C++ object src/libkiwix.so.14.0.0.p/html_dumper.cpp.o
[30/81] Compiling C++ object test/otherTools.p/otherTools.cpp.o
[31/81] Compiling C++ object src/libkiwix.so.14.0.0.p/library.cpp.o
[32/81] Compiling C++ object test/library.p/library.cpp.o
[33/81] Compiling C++ object test/library_server.p/library_server.cpp.o
[34/81] Compiling C++ object test/server_search.p/server_search.cpp.o
[35/81] Compiling C++ object test/server.p/server.cpp.o
ninja: build stopped: subcommand failed.</pre>

zim-tools
<pre>/nix/store/1rkdkzli4h7vnd85zd4vgmbnw6dyvkil-libzim-9.5.0/include/zim/archive.h:373:41: note: declared here
  373 |       DEPRECATED std::set&lt;unsigned int&gt; getIllustrationSizes() const;
      |                                         ^~~~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
[44/51] Compiling C++ object test/zimcheck-test.p/.._src_metadata.cpp.o
[45/51] Compiling C++ object test/zimcheck-test.p/.._src_zimcheck_checks.cpp.o
FAILED: [code=1] test/zimcheck-test.p/.._src_zimcheck_checks.cpp.o
g++ -Itest/zimcheck-test.p -Itest -I../test -I/nix/store/sxbd05cr4ckhdvmqmz38851am9mg3fr5-gtest-1.17.0-dev/include -I/nix/store/1rkdkzli4h7vnd85zd4vgmbnw6dyvkil-libzim-9.5.0/include -I/nix/store/y3b549nnjrn2apah7mfwzz6zwnidpflq-icu4c-76.1-dev/include -I/nix/store/i88nzhn2flw3kmh6kknz367nqi1l2rwc-docopt.cpp-0.6.3/include/docopt -I/nix/store/wjxggaqw2rdj40hans33adclw8khmk2c-gumbo-0.13.2/include -I/nix/store/ikl1b9wr9b5bcr08sb76xhxpimadx47y-file-5.45-dev/include -I/nix/store/wlafyp4d5mjdfvkj88m4l2a84fzcxjfv-zlib-1.3.1-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 &#x27;-DVERSION=&quot;3.6.0&quot;&#x27; -DGTEST_HAS_PTHREAD=1 -MD -MQ test/zimcheck-test.p/.._src_zimcheck_checks.cpp.o -MF test/zimcheck-test.p/.._src_zimcheck_checks.cpp.o.d -o test/zimcheck-test.p/.._src_zimcheck_checks.cpp.o -c ../src/zimcheck/checks.cpp
../src/zimcheck/checks.cpp: In function &#x27;void test_favicon(const zim::Archive&amp;, ErrorLogger&amp;)&#x27;:
../src/zimcheck/checks.cpp:270:64: error: &#x27;std::set&lt;unsigned int&gt; zim::Archive::getIllustrationSizes() const&#x27; is deprecated [-Werror=deprecated-declarations]
  270 |     const auto illustrationSizes = archive.getIllustrationSizes();
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from ../src/zimcheck/checks.cpp:17:
/nix/store/1rkdkzli4h7vnd85zd4vgmbnw6dyvkil-libzim-9.5.0/include/zim/archive.h:373:41: note: declared here
  373 |       DEPRECATED std::set&lt;unsigned int&gt; getIllustrationSizes() const;
      |                                         ^~~~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
[46/51] Compiling C++ object test/zimwriterfs-zimcreatorfs.p/.._src_zimwriterfs_zimcreatorfs.cpp.o
[47/51] Compiling C++ object test/tools-test.p/.._src_zimwriterfs_zimcreatorfs.cpp.o
ninja: build stopped: subcommand failed.</pre>
