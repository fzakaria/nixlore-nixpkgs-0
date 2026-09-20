From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokinet: fix build, 0.9.13 -> 0.9.14
Date: Sun, 20 Sep 2026 22:08:47 +0000
Message-ID: <518187.c5753026101@nixpkgs.nixlore.dev>
In-Reply-To: <518187@nixpkgs.nixlore.dev>
References: <518187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518187#issuecomment-5753026101
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518187`
Commit: `1e7a699650b416e481d9bd2da6f2bf4970177368`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lokinet

---

lokinet
<pre>In file included from /build/source/llarp/util/types.hpp:6,
                 from /build/source/llarp/util/time.hpp:3,
                 from /build/source/llarp/util/time.cpp:1:
/build/source/external/oxen-logging/include/oxen/log/format.hpp: In member function &#x27;constexpr auto oxen::log::detail::fmt_wrapper&lt;Format&gt;::operator()(T&amp;&amp; ...) &amp;&amp;&#x27;:
/build/source/external/oxen-logging/include/oxen/log/format.hpp:72:25: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;; did you mean &#x27;std::format&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
   72 |             return fmt::format(Format.sv(), std::forward&lt;T&gt;(args)...);
      |                         ^~~~~~
In file included from /nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0/include/c++/15.3.0/bits/chrono_io.h:41,
                 from /nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0/include/c++/15.3.0/chrono:3378,
                 from /build/source/llarp/util/types.hpp:4:
/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: &#x27;std::format&#x27; declared here
 4917 |     format(const locale&amp; __loc, wformat_string&lt;_Args...&gt; __fmt,
      |     ^~~~~~
make[2]: *** [llarp/CMakeFiles/lokinet-util.dir/build.make:93: llarp/CMakeFiles/lokinet-util.dir/util/bencode.cpp.o] Error 1
make[2]: *** [llarp/CMakeFiles/lokinet-util.dir/build.make:149: llarp/CMakeFiles/lokinet-util.dir/util/logging/buffer.cpp.o] Error 1
[ 38%] Linking CXX shared library liboxenmq.so
[ 38%] Built target oxenmq
make[2]: *** [llarp/CMakeFiles/lokinet-util.dir/build.make:233: llarp/CMakeFiles/lokinet-util.dir/util/time.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:694: llarp/CMakeFiles/lokinet-util.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
