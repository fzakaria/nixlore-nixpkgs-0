From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog_trace: 1.16.0 -> 1.19.1
Date: Thu, 07 May 2026 13:58:13 +0000
Message-ID: <517449.c4397762124@nixpkgs.nixlore.dev>
In-Reply-To: <517449@nixpkgs.nixlore.dev>
References: <517449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517449#issuecomment-4397762124
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517449`
Commit: [`6abb3f4acd9cdf52a8e38aeceb060d28eb70ffb0`](https://github.com/NixOS/nixpkgs/commit/6abb3f4acd9cdf52a8e38aeceb060d28eb70ffb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6abb3f4acd9cdf52a8e38aeceb060d28eb70ffb0..pull/517449/head))
Merge: [`e6fcaa2c9747cdce4a82ccd9c3c2b2adca77abf1`](https://github.com/NixOS/nixpkgs/commit/e6fcaa2c9747cdce4a82ccd9c3c2b2adca77abf1)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/25496087053

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- php82Extensions.datadog_trace
- php83Extensions.datadog_trace
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
- php85Extensions.datadog_trace

---

Error logs: `x86_64-linux`

php82Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/main -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/TSRM -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/Zend -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/ext -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/main -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/TSRM -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/Zend -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/ext -I/nix/store/dyc02dx79a8y1lq79ynx1frvy33szafq-php-8.2.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:395: ext/handlers_signal.lo] Error 1</pre>

php83Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/main -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/TSRM -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/Zend -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/ext -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/main -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/TSRM -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/Zend -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/ext -I/nix/store/yvs59hdsjhmdaj79fr7xyh6drn3xy5bl-php-8.3.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:399: ext/handlers_signal.lo] Error 1</pre>

phpExtensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/main -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/TSRM -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/Zend -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/ext -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/main -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/TSRM -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/Zend -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/ext -I/nix/store/gm3v9zr42y00win52pqmbgmp1j8a8zpd-php-8.4.20-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:393: ext/handlers_signal.lo] Error 1</pre>

php85Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/main -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/TSRM -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/Zend -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/ext -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/main -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/TSRM -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/Zend -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/ext -I/nix/store/0lyh7mia61bnp50757173r466brmm19l-php-8.5.5-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:393: ext/handlers_signal.lo] Error 1</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- php82Extensions.datadog_trace
- php83Extensions.datadog_trace
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
- php85Extensions.datadog_trace

---

Error logs: `aarch64-linux`

php82Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/main -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/TSRM -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/Zend -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/ext -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/main -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/TSRM -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/Zend -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/ext -I/nix/store/if5y381x5ggwcsh5xqa5wd6mjkrxs9jd-php-8.2.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:395: ext/handlers_signal.lo] Error 1</pre>

php83Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/main -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/TSRM -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/Zend -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/ext -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/build/source/include -I/build/source/main -I/build/source -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/main -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/TSRM -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/Zend -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/ext -I/nix/store/jk8j5vr876fz5vbmnpvgy8kp0m703dkh-php-8.3.30-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:399: ext/handlers_signal.lo] Error 1</pre>

phpExtensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/main -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/TSRM -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/Zend -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/ext -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/main -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/TSRM -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/Zend -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/ext -I/nix/store/ydy7g683vg6ajj4paaw4965nhkpxqc13-php-8.4.20-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:393: ext/handlers_signal.lo] Error 1</pre>

php85Extensions.datadog_trace
<pre>      |                                           ^
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
/build/source/zend_abstract_interface/zai_assert/zai_assert.h:57:43: warning: statement with no effect [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value8;;]
   57 | #define ZAI_ASSERT(cond) (ZAI_ASSUME(cond), true)
      |                          ~~~~~~~~~~~~~~~~~^~~~~~~
/build/source/zend_abstract_interface/config/../env/env.h:69:5: note: in expansion of macro &#x27;ZAI_ASSERT&#x27;
   69 |     ZAI_ASSERT(name.ptr &amp;&amp; &quot;zai_sys_getenv: detected null zai_str.ptr&quot;);
      |     ^~~~~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
cc1: note: unrecognized command-line option &#x27;-Wno-microsoft-anon-tag&#x27; may have been intended to silence earlier diagnostics
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/main -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/TSRM -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/Zend -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/ext -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations  -DHAVE_CONFIG_H  -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden  -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -o ext/handlers_signal.lo  -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo
 gcc -I. -I/build/source -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/main -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/TSRM -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/Zend -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/ext -I/nix/store/v6jn2a9xqhhwry1018z50ybblkw5n5lh-php-8.5.5-dev/include/php/ext/date/lib -I/build/source -I/build/source/ext -I/build/source/zend_abstract_interface -I/build/source/ext/vendor -I/build/source/ext/vendor/zai/hook -I/build/source/ext/vendor/mpack -I/build/source/ext/vendor/mt19937 -I/build/source/src/dogstatsd -I/build/source/ext/integrations -DHAVE_CONFIG_H -g -O2 -fms-extensions -Wno-microsoft-anon-tag -D_GNU_SOURCE -fms-extensions -Wno-microsoft-anon-tag -pthread -fvisibility=hidden -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Wall -std=gnu11 -DZEND_COMPILE_DL_EXT=1 -c /build/source/ext/handlers_signal.c -MMD -MF ext/handlers_signal.dep -MT ext/handlers_signal.lo  -fPIC -DPIC -o ext/.libs/handlers_signal.o
/build/source/ext/handlers_signal.c:8:12: fatal error: valgrind/valgrind.h: No such file or directory
    8 | #  include &lt;valgrind/valgrind.h&gt;
      |            ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:393: ext/handlers_signal.lo] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php82Extensions.datadog_trace
- php83Extensions.datadog_trace
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
- php85Extensions.datadog_trace

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php82Extensions.datadog_trace
- php83Extensions.datadog_trace
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
- php85Extensions.datadog_trace
