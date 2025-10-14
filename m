From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drat: init at 0.1.3-unstable-2024-01-07
Date: Tue, 14 Oct 2025 00:07:20 +0000
Message-ID: <451809.c3399454961@nixpkgs.nixlore.dev>
In-Reply-To: <451809@nixpkgs.nixlore.dev>
References: <451809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451809#issuecomment-3399454961
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451809`
Commit: [`178b3e64d2ff8da1d2ce8323fc31b63d4817fdb1`](https://github.com/NixOS/nixpkgs/commit/178b3e64d2ff8da1d2ce8323fc31b63d4817fdb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/178b3e64d2ff8da1d2ce8323fc31b63d4817fdb1..pull/451809/head))
Merge: [`2c3f12397243c54dc8a50e90e85492ac6a6d0d2e`](https://github.com/NixOS/nixpkgs/commit/2c3f12397243c54dc8a50e90e85492ac6a6d0d2e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480826908

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drat

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- drat

---

Error logs: `x86_64-darwin`

drat
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1vjyaybzq26zggwhcw0kml05aknj9s6v-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash CFLAGS=-Wno-error=unused-result
GCHS +++ include/drat/time.h +++ out/include/drat/time.gch
Created directory `out/include/drat`.
gcc -Wno-error=unused-result -std=c99 -D _GNU_SOURCE -Werror -Wall -Wextra -Wno-incompatible-pointer-types -Wno-multichar -Wno-unused-variable -Wno-unused-parameter -Wno-missing-field-initializers -I./include -I/usr/local/Cellar/argp-standalone/1.3/include/ -c &quot;include/drat/time.h&quot; -o &quot;out/include/drat/time.gch&quot;
/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:53: out/include/drat/time.gch] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- drat

---

Error logs: `aarch64-darwin`

drat
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1vjyaybzq26zggwhcw0kml05aknj9s6v-source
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
build flags: SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash CFLAGS=-Wno-error=unused-result
GCHS +++ include/drat/time.h +++ out/include/drat/time.gch
Created directory `out/include/drat`.
gcc -Wno-error=unused-result -std=c99 -D _GNU_SOURCE -Werror -Wall -Wextra -Wno-incompatible-pointer-types -Wno-multichar -Wno-unused-variable -Wno-unused-parameter -Wno-missing-field-initializers -I./include -I/usr/local/Cellar/argp-standalone/1.3/include/ -c &quot;include/drat/time.h&quot; -o &quot;out/include/drat/time.gch&quot;
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:53: out/include/drat/time.gch] Error 127</pre>
