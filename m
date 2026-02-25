From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtproxy: init at 1-unstable-2025-11-04
Date: Wed, 25 Feb 2026 01:59:55 +0000
Message-ID: <492798.c3956236650@nixpkgs.nixlore.dev>
In-Reply-To: <492798@nixpkgs.nixlore.dev>
References: <492798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492798#issuecomment-3956236650
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492798`
Commit: [`b706c26f98ac66ee734d47ff8ea1490e725bad00`](https://github.com/NixOS/nixpkgs/commit/b706c26f98ac66ee734d47ff8ea1490e725bad00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b706c26f98ac66ee734d47ff8ea1490e725bad00..pull/492798/head))
Merge: [`be0cb1467d1896e12003731d45ea9391830383ae`](https://github.com/NixOS/nixpkgs/commit/be0cb1467d1896e12003731d45ea9391830383ae)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/22378701175

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mtproxy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mtproxy

---

Error logs: `aarch64-linux`

mtproxy
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h088cssvjskg3sp8rfm4xb2xl7m29mhh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash
/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash: line 1: git: command not found
gcc  -O3 -std=gnu11 -Wall -Wno-array-bounds -mpclmul -march=core2 -mfpmath=sse -mssse3 -fno-strict-aliasing -fno-strict-overflow -fwrapv -DAES=1 -DCOMMIT=\&quot;\&quot; -D_GNU_SOURCE=1 -D_FILE_OFFSET_BITS=64 -iquote common -iquote . -c -MP -MD -MF dep/mtproto/mtproto-proxy.d -MQ objs/mtproto/mtproto-proxy.o -o objs/mtproto/mtproto-proxy.o mtproto/mtproto-proxy.c
gcc: error: unrecognized command-line option &#x27;-mpclmul&#x27;
gcc: error: unrecognized command-line option &#x27;-mfpmath=sse&#x27;
gcc: error: unrecognized command-line option &#x27;-mssse3&#x27;
make: *** [Makefile:86: objs/mtproto/mtproto-proxy.o] Error 1</pre>
