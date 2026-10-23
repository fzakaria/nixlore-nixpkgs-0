From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 4.25.9.0 -> 4.26.270
Date: Fri, 23 Oct 2026 07:37:10 +0000
Message-ID: <573758.c6359953963@nixpkgs.nixlore.dev>
In-Reply-To: <573758@nixpkgs.nixlore.dev>
References: <573758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573758#issuecomment-6359953963
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573758`
Commit: `f7fd92f68d63240814e010b155defeee7708b6d9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gerbera

  ✅ 24 packages built:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole_0_5
- dovecot-fts-flatcurve
- libtransmission_4
- dovecot_2_3
- inotify-tools
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- transmission_4
- gitwatch
- git-sync
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- sshlatex
- kmscon
- nextcloud-client
- llpp
- transmission_4-qt
- fragments
- miriway
- expressvpn
- CuboCore.coretoppings
- transmission_4-gtk
- lomiri.lomiri-session
- tests.lib-tests

---

gerbera
<pre>      |             ^~~~~~~~~
In file included from /build/source/src/util/logger.h:43,
                 from /build/source/src/config/result/edit_helper.h:30,
                 from /build/source/src/config/result/autoscan.h:39,
                 from /build/source/src/config/config_definition.cc:31:
/build/source/src/util/thread_runner.h: In member function &#x27;void ThreadRunner&lt;Condition, Mutex&gt;::startThread()&#x27;:
/build/source/src/util/thread_runner.h:194:73: error: &#x27;strerror&#x27; is not a member of &#x27;std&#x27;; did you mean &#x27;perror&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |                                                                         ^~~~~~~~
/build/source/src/util/thread_runner.h:194:13: note: in expansion of macro &#x27;log_error&#x27;
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |             ^~~~~~~~~
[ 11%] Building CXX object CMakeFiles/libgerbera.dir/src/config/result/directory_tweak.cc.o
[ 11%] Building CXX object CMakeFiles/libgerbera.dir/src/config/result/dynamic_content.cc.o
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:261: CMakeFiles/libgerbera.dir/src/config/result/autoscan.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:191: CMakeFiles/libgerbera.dir/src/config/config_manager.cc.o] Error 1
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:163: CMakeFiles/libgerbera.dir/src/config/config_definition.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/libgerbera.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
