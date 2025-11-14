From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_net: 0.19.7 -> 0.20.2
Date: Fri, 14 Nov 2025 08:24:46 +0000
Message-ID: <461244.c3531547856@nixpkgs.nixlore.dev>
In-Reply-To: <461244@nixpkgs.nixlore.dev>
References: <461244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461244#issuecomment-3531547856
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461244`
Commit: `3037ab876c5fc86a989e57db02eeb9eb0fb495bf`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---

Error logs: `x86_64-darwin`

postgresql13Packages.pg_net
<pre>https://nix-community.cachix.org/4h0ddc02rdym4x569fysqa3d7spgmas3.narinfo
https://temp-cache.nix-community.org/4h0ddc02rdym4x569fysqa3d7spgmas3.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/b2823vb5b40zr7yz8vva56cwqk24p00b-postgresql-13.23-dev/include/server -I/nix/store/b2823vb5b40zr7yz8vva56cwqk24p00b-postgresql-13.23-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql14Packages.pg_net
<pre>https://nix-community.cachix.org/n72vfvj7nhndw6iyqbchjqn9ap4vajmc.narinfo
https://temp-cache.nix-community.org/n72vfvj7nhndw6iyqbchjqn9ap4vajmc.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/z609xaj113jckd832lmw8i40xcg1gx6y-postgresql-14.20-dev/include/server -I/nix/store/z609xaj113jckd832lmw8i40xcg1gx6y-postgresql-14.20-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/ck4bfmkr15s100mh1yxhkc2bhrvkyh97-lz4-1.10.0-dev/include -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql15Packages.pg_net
<pre>https://nix-community.cachix.org/gw1mqfcmb2n7lq0cvd119p36inhpj1fq.narinfo
https://temp-cache.nix-community.org/gw1mqfcmb2n7lq0cvd119p36inhpj1fq.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/6zd6b3f25w1qgzpghac3f17v9g7w5k15-postgresql-15.15-dev/include/server -I/nix/store/6zd6b3f25w1qgzpghac3f17v9g7w5k15-postgresql-15.15-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/ck4bfmkr15s100mh1yxhkc2bhrvkyh97-lz4-1.10.0-dev/include -I/nix/store/mmkwr7zx4jd2hv31xk9zvi7cry5j2hb3-zstd-1.5.7-dev/include -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql16Packages.pg_net
<pre>https://nix-community.cachix.org/jnijcgd785aga5dhpna7wh0v7wclbwgc.narinfo
https://temp-cache.nix-community.org/jnijcgd785aga5dhpna7wh0v7wclbwgc.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/mck52ybxgn2d05rvrsrww99b831qx94m-postgresql-16.11-dev/include/server -I/nix/store/mck52ybxgn2d05rvrsrww99b831qx94m-postgresql-16.11-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/ck4bfmkr15s100mh1yxhkc2bhrvkyh97-lz4-1.10.0-dev/include -I/nix/store/mmkwr7zx4jd2hv31xk9zvi7cry5j2hb3-zstd-1.5.7-dev/include -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresqlPackages.pg_net
<pre>https://nix-community.cachix.org/pgfvc8n4r5sik0v0pjgwjva5h6csy1a9.narinfo
https://temp-cache.nix-community.org/pgfvc8n4r5sik0v0pjgwjva5h6csy1a9.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/9vrg7845l8wy9na4bw57jrhszzb8cvqq-postgresql-17.7-dev/include/server -I/nix/store/9vrg7845l8wy9na4bw57jrhszzb8cvqq-postgresql-17.7-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/ck4bfmkr15s100mh1yxhkc2bhrvkyh97-lz4-1.10.0-dev/include -I/nix/store/mmkwr7zx4jd2hv31xk9zvi7cry5j2hb3-zstd-1.5.7-dev/include -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql18Packages.pg_net
<pre>https://nix-community.cachix.org/mx5m49v66b8cckbljw37j6g86xmr62zx.narinfo
https://temp-cache.nix-community.org/mx5m49v66b8cckbljw37j6g86xmr62zx.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/h39ip0sr4j5m1z9ri94zlnhbvkw8vnhf-postgresql-18.1-dev/include/server -I/nix/store/h39ip0sr4j5m1z9ri94zlnhbvkw8vnhf-postgresql-18.1-dev/include/internal -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/l4npjh2r91r23j5n2yrazzls4l19xqf6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/ck4bfmkr15s100mh1yxhkc2bhrvkyh97-lz4-1.10.0-dev/include -I/nix/store/mmkwr7zx4jd2hv31xk9zvi7cry5j2hb3-zstd-1.5.7-dev/include -I/nix/store/j24pn4dn2vndwmaxx3ld02ll86wfhf63-icu4c-76.1-dev/include    -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

---

Error logs: `aarch64-darwin`

postgresql13Packages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/2nmn8rn1j5cjmws8mkx4r7gsr3dfszdv-postgresql-13.23-dev/include/server -I/nix/store/2nmn8rn1j5cjmws8mkx4r7gsr3dfszdv-postgresql-13.23-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql14Packages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/p552i1v84k0x42cg7mpjdsgh73p9vivy-postgresql-14.20-dev/include/server -I/nix/store/p552i1v84k0x42cg7mpjdsgh73p9vivy-postgresql-14.20-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql15Packages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/g7nvsv0k09lzaf1imr1nwy5qxvarqysf-postgresql-15.15-dev/include/server -I/nix/store/g7nvsv0k09lzaf1imr1nwy5qxvarqysf-postgresql-15.15-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/51frgp7qfgmnx7kzqw348pr0vvfjz151-zstd-1.5.7-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql16Packages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/344jwyy8kvdqm3c1v2s520vk8hj1cg46-postgresql-16.11-dev/include/server -I/nix/store/344jwyy8kvdqm3c1v2s520vk8hj1cg46-postgresql-16.11-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/51frgp7qfgmnx7kzqw348pr0vvfjz151-zstd-1.5.7-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresqlPackages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/i8f51b2r9i790nwmqydxrkk0ck1cg5nh-postgresql-17.7-dev/include/server -I/nix/store/i8f51b2r9i790nwmqydxrkk0ck1cg5nh-postgresql-17.7-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/51frgp7qfgmnx7kzqw348pr0vvfjz151-zstd-1.5.7-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include  -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>

postgresql18Packages.pg_net
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/2xbijql6bnklamgpq2yyz3f1dgjzdz4d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\&quot;0.20.1\&quot; -I. -I./ -I/nix/store/8pshmbdf0bkk1liyrfazm53xnnpv82pf-postgresql-18.1-dev/include/server -I/nix/store/8pshmbdf0bkk1liyrfazm53xnnpv82pf-postgresql-18.1-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/51frgp7qfgmnx7kzqw348pr0vvfjz151-zstd-1.5.7-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include    -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer &#x27;error_msg&#x27; will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle-&gt;ez_handle, handle-&gt;timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: src/core.o] Error 1</pre>
