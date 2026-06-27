From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.{age,pg_hint_plan,pg_safeupdate,pgaudit}: clean up sources
Date: Sat, 27 Jun 2026 13:57:42 +0000
Message-ID: <536045.c4818157339@nixpkgs.nixlore.dev>
In-Reply-To: <536045@nixpkgs.nixlore.dev>
References: <536045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536045#issuecomment-4818157339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536045`
Commit: `7ed292fb378e0098c2eb34755034b243c15e7e6f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_safeupdate

  :white_check_mark: 6 packages built:

- postgresql14Packages.pg_safeupdate
- postgresql15Packages.pg_safeupdate
- postgresql16Packages.pg_safeupdate
- postgresqlPackages.pg_safeupdate (postgresql17Packages.pg_safeupdate)
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pgaudit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_safeupdate

  :white_check_mark: 6 packages built:

- postgresql14Packages.pg_safeupdate
- postgresql15Packages.pg_safeupdate
- postgresql16Packages.pg_safeupdate
- postgresqlPackages.pg_safeupdate (postgresql17Packages.pg_safeupdate)
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pgaudit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql19Packages.pg_safeupdate

  :white_check_mark: 6 packages built:

- postgresql14Packages.pg_safeupdate
- postgresql15Packages.pg_safeupdate
- postgresql16Packages.pg_safeupdate
- postgresqlPackages.pg_safeupdate (postgresql17Packages.pg_safeupdate)
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pgaudit

---

postgresql19Packages.pg_safeupdate
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/server -I/nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/internal -D_GNU_SOURCE  -I/nix/store/35wfzwiy77ab9dhzjblb4kmdnckss40i-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/ian1yhyjb7vwm688wmz5gbj2s0lkk7mp-lz4-1.10.0-dev/include -I/nix/store/901v08c2caadg21jidzpy00d3lzjgrdc-zstd-1.5.7-dev/include -I/nix/store/4frdj7794qnfzk7vjawqyq3d5jx6iyav-icu4c-76.1-dev/include -I/nix/store/r9kdpw6c7bhfbr6bcqpd3hgv6zaz3x7z-numactl-2.0.18-dev/include -I/nix/store/lb93v0qrjhz1qvybmw5f3m8y5zk95c5f-liburing-2.14-dev/include  -c -o safeupdate.o safeupdate.c
safeupdate.c:55:3: warning: unannotated fall-through between switch labels [-Wimplicit-fallthrough]
   55 |                 default:
      |                 ^
safeupdate.c:55:3: note: insert &#x27;break;&#x27; to avoid fall-through
   55 |                 default:
      |                 ^
      |                 break;
safeupdate.c:74:26: error: incompatible function pointer types assigning to &#x27;post_parse_analyze_hook_type&#x27; (aka &#x27;void (*)(struct ParseState *, struct Query *, const struct JumbleState *)&#x27;) from &#x27;void (ParseState *, Query *, JumbleState *)&#x27; (aka &#x27;void (struct ParseState *, struct Query *, struct JumbleState *)&#x27;) [-Wincompatible-function-pointer-types]
   74 |         post_parse_analyze_hook = delete_needs_where_check;
      |                                 ^ ~~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: safeupdate.o] Error 1</pre>

---

postgresql19Packages.pg_safeupdate
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/server -I/nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/internal -D_GNU_SOURCE  -I/nix/store/ak0xyhnhka0xqspv0k4xwidz1yb2hwis-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/07zn0nbmg6zwk65pdisyg4wrqmfqcb4c-lz4-1.10.0-dev/include -I/nix/store/8v92jad23pwz857jmpmjqzzans0vlhlm-zstd-1.5.7-dev/include -I/nix/store/qxl6jkk0rhqm8wyl9fxdc4kwclvlr4r0-icu4c-76.1-dev/include -I/nix/store/k1pqzxvy1bwnmlb2lzwk7w8axrgsrmhq-numactl-2.0.18-dev/include -I/nix/store/145yvjasz8k6dvi7hb7zpw74qhjkphvv-liburing-2.14-dev/include  -c -o safeupdate.o safeupdate.c
safeupdate.c:55:3: warning: unannotated fall-through between switch labels [-Wimplicit-fallthrough]
   55 |                 default:
      |                 ^
safeupdate.c:55:3: note: insert &#x27;break;&#x27; to avoid fall-through
   55 |                 default:
      |                 ^
      |                 break;
safeupdate.c:74:26: error: incompatible function pointer types assigning to &#x27;post_parse_analyze_hook_type&#x27; (aka &#x27;void (*)(struct ParseState *, struct Query *, const struct JumbleState *)&#x27;) from &#x27;void (ParseState *, Query *, JumbleState *)&#x27; (aka &#x27;void (struct ParseState *, struct Query *, struct JumbleState *)&#x27;) [-Wincompatible-function-pointer-types]
   74 |         post_parse_analyze_hook = delete_needs_where_check;
      |                                 ^ ~~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: safeupdate.o] Error 1</pre>

---

postgresql19Packages.pg_safeupdate
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition  -fvisibility=hidden -I. -I./ -I/nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/server -I/nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/internal -isysroot /nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/vpkr7whrl6gyf5y46xcl7lcrhi23ikym-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/1a0xh23j0sbyyd7wslha6aygpqjag55y-lz4-1.10.0-dev/include -I/nix/store/4jdw27jn3hmrvr7z0pjy6czd9v0fl23f-zstd-1.5.7-dev/include -I/nix/store/4fpj3jcmal1yxfv7y0g9zsjwz783gys6-icu4c-76.1-dev/include    -c -o safeupdate.o safeupdate.c
safeupdate.c:55:3: warning: unannotated fall-through between switch labels [-Wimplicit-fallthrough]
   55 |                 default:
      |                 ^
safeupdate.c:55:3: note: insert &#x27;break;&#x27; to avoid fall-through
   55 |                 default:
      |                 ^
      |                 break;
safeupdate.c:74:26: error: incompatible function pointer types assigning to &#x27;post_parse_analyze_hook_type&#x27; (aka &#x27;void (*)(struct ParseState *, struct Query *, const struct JumbleState *)&#x27;) from &#x27;void (ParseState *, Query *, JumbleState *)&#x27; (aka &#x27;void (struct ParseState *, struct Query *, struct JumbleState *)&#x27;) [-Wincompatible-function-pointer-types]
   74 |         post_parse_analyze_hook = delete_needs_where_check;
      |                                 ^ ~~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: safeupdate.o] Error 1</pre>
