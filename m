From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Tue, 10 Feb 2026 08:36:08 +0000
Message-ID: <488387.c3876154477@nixpkgs.nixlore.dev>
In-Reply-To: <488387@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387#issuecomment-3876154477
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488387`
Commit: `ea7983fa06b95af2515b378b148f729738bc0f30`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.pg_tracing

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_tracing
- postgresql15Packages.pg_tracing
- postgresql16Packages.pg_tracing
- postgresqlPackages.pg_tracing (postgresql17Packages.pg_tracing)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.pg_tracing

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_tracing
- postgresql15Packages.pg_tracing
- postgresql16Packages.pg_tracing
- postgresqlPackages.pg_tracing (postgresql17Packages.pg_tracing)

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_tracing

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_tracing
- postgresql15Packages.pg_tracing
- postgresql16Packages.pg_tracing
- postgresqlPackages.pg_tracing (postgresql17Packages.pg_tracing)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_tracing

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_tracing
- postgresql15Packages.pg_tracing
- postgresql16Packages.pg_tracing
- postgresqlPackages.pg_tracing (postgresql17Packages.pg_tracing)

---

Error logs: `x86_64-linux`

postgresql18Packages.pg_tracing
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Werror -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/2jgx6hqc5vg201i2fw080rkg36wrqy0q-postgresql-18.1-dev/include/server -I/nix/store/2jgx6hqc5vg201i2fw080rkg36wrqy0q-postgresql-18.1-dev/include/internal -D_GNU_SOURCE  -I/nix/store/yl9p47yg3qzw1xf9b3pnfav0mgy1qik9-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/88lgndhs08kfy8zvni94gw9lnj8mk99f-lz4-1.10.0-dev/include -I/nix/store/jqg7km1ki8in7njqn4q0095p10w8fgm0-zstd-1.5.7-dev/include -I/nix/store/y3b549nnjrn2apah7mfwzz6zwnidpflq-icu4c-76.1-dev/include -I/nix/store/myspz1w3bdmicigia1j98wlqyzvsk5ax-numactl-2.0.18-dev/include -I/nix/store/myjfl2rw6jfq4fs5w585jiw2p69f4zlv-liburing-2.13-dev/include  -c -o src/pg_tracing.o src/pg_tracing.c
src/pg_tracing.c:536:21: error: incompatible function pointer types assigning to &#x27;ExecutorStart_hook_type&#x27; (aka &#x27;void (*)(struct QueryDesc *, int)&#x27;) from &#x27;bool (QueryDesc *, int)&#x27; (aka &#x27;bool (struct QueryDesc *, int)&#x27;) [-Wincompatible-function-pointer-types]
  536 |         ExecutorStart_hook = pg_tracing_ExecutorStart;
      |                            ^ ~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1812:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1812 |                         return prev_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1814:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1814 |                         return standard_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1839:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1839 |                 res = prev_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1841:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1841 |                 res = standard_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 errors generated.
make: *** [&lt;builtin&gt;: src/pg_tracing.o] Error 1</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.pg_tracing
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Werror -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/x6ga0c7fgmp6bxnbn5l1b6b39v54l224-postgresql-18.1-dev/include/server -I/nix/store/x6ga0c7fgmp6bxnbn5l1b6b39v54l224-postgresql-18.1-dev/include/internal -D_GNU_SOURCE  -I/nix/store/wcp4b4rp8k1iigl43hc7i3nksq3q3agk-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/mwx8dwpxr3vdalidn7b4y4mg3qyfc1ll-lz4-1.10.0-dev/include -I/nix/store/s2wy3dpvj2v44i6dx4y4pq4d7x06pihi-zstd-1.5.7-dev/include -I/nix/store/ljw7mv8jgnw7gkagrxc3q6if1sghwbqn-icu4c-76.1-dev/include -I/nix/store/m3zgxz59lzj7r8gw54k41vygqs4rgvyv-numactl-2.0.18-dev/include -I/nix/store/b6wp0pkys0sxybxbkjjx8bqjmkd51hnf-liburing-2.13-dev/include  -c -o src/pg_tracing.o src/pg_tracing.c
src/pg_tracing.c:536:21: error: incompatible function pointer types assigning to &#x27;ExecutorStart_hook_type&#x27; (aka &#x27;void (*)(struct QueryDesc *, int)&#x27;) from &#x27;bool (QueryDesc *, int)&#x27; (aka &#x27;bool (struct QueryDesc *, int)&#x27;) [-Wincompatible-function-pointer-types]
  536 |         ExecutorStart_hook = pg_tracing_ExecutorStart;
      |                            ^ ~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1812:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1812 |                         return prev_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1814:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1814 |                         return standard_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1839:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1839 |                 res = prev_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1841:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1841 |                 res = standard_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 errors generated.
make: *** [&lt;builtin&gt;: src/pg_tracing.o] Error 1</pre>

---

Error logs: `x86_64-darwin`

postgresql18Packages.pg_tracing
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Werror -fvisibility=hidden -I. -I./ -I/nix/store/8i9pa1zxbyl778q9qvcnd5n8zvd5alys-postgresql-18.1-dev/include/server -I/nix/store/8i9pa1zxbyl778q9qvcnd5n8zvd5alys-postgresql-18.1-dev/include/internal -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/18kdbs2m7xnip0ga1acj70a347xyppca-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/3da2w6vi4sz9bfmzak6g7h5xpg4141p5-lz4-1.10.0-dev/include -I/nix/store/2xmg64byvnnh5f8cs79hgw4yxbfmgcrc-zstd-1.5.7-dev/include -I/nix/store/xcjp6k9fl5lxl9fyvjglhmk477sa99ja-icu4c-76.1-dev/include    -c -o src/pg_tracing.o src/pg_tracing.c
src/pg_tracing.c:536:21: error: incompatible function pointer types assigning to &#x27;ExecutorStart_hook_type&#x27; (aka &#x27;void (*)(struct QueryDesc *, int)&#x27;) from &#x27;bool (QueryDesc *, int)&#x27; (aka &#x27;bool (struct QueryDesc *, int)&#x27;) [-Wincompatible-function-pointer-types]
  536 |         ExecutorStart_hook = pg_tracing_ExecutorStart;
      |                            ^ ~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1812:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1812 |                         return prev_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1814:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1814 |                         return standard_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1839:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1839 |                 res = prev_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1841:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1841 |                 res = standard_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 errors generated.
make: *** [&lt;builtin&gt;: src/pg_tracing.o] Error 1</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.pg_tracing
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Werror -fvisibility=hidden -I. -I./ -I/nix/store/y8l17av8lswl066sf6rqaspzkxhyr1y3-postgresql-18.1-dev/include/server -I/nix/store/y8l17av8lswl066sf6rqaspzkxhyr1y3-postgresql-18.1-dev/include/internal -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/15s839dp2acwndy2wkz8ip6wan92f94y-lz4-1.10.0-dev/include -I/nix/store/s02a36i388v6m1wsfzb9w0zjxrppkam4-zstd-1.5.7-dev/include -I/nix/store/3n4vmlkdij5rkcxhaa7mgd0ky7p7kgfb-icu4c-76.1-dev/include    -c -o src/pg_tracing.o src/pg_tracing.c
src/pg_tracing.c:536:21: error: incompatible function pointer types assigning to &#x27;ExecutorStart_hook_type&#x27; (aka &#x27;void (*)(struct QueryDesc *, int)&#x27;) from &#x27;bool (QueryDesc *, int)&#x27; (aka &#x27;bool (struct QueryDesc *, int)&#x27;) [-Wincompatible-function-pointer-types]
  536 |         ExecutorStart_hook = pg_tracing_ExecutorStart;
      |                            ^ ~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1812:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1812 |                         return prev_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1814:11: error: returning &#x27;void&#x27; from a function with incompatible result type &#x27;bool&#x27;
 1814 |                         return standard_ExecutorStart(queryDesc, eflags);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1839:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1839 |                 res = prev_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/pg_tracing.c:1841:7: error: assigning to &#x27;bool&#x27; from incompatible type &#x27;void&#x27;
 1841 |                 res = standard_ExecutorStart(queryDesc, eflags);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 errors generated.
make: *** [&lt;builtin&gt;: src/pg_tracing.o] Error 1</pre>
