From: "jblik" <jblik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pulsarr
Date: Sat, 17 Oct 2026 14:50:20 +0000
Message-ID: <574409.c6235313788@nixpkgs.nixlore.dev>
In-Reply-To: <574409@nixpkgs.nixlore.dev>
References: <574409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574409#issuecomment-6235313788
X-GitHub-Login: jblik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574409`
Commit: `ca3f0baa07cda4508b2b898d9ac0638b2d1beadc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pulsarr

---

pulsarr
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9ibgkpfm1pbsfnpi6ppqjdgbmzy5b6sh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in node_modules
node_modules/pino-abstract-transport/.husky/pre-commit: interpreter directive changed from &quot;#!/usr/bin/env sh&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh&quot;
node_modules/thread-stream/test/ts/transpile.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh&quot;
node_modules/pino/inc-version.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
$ bun run clean:server &amp;&amp; bun run build:server &amp;&amp; bun run clean:client &amp;&amp; bun run --bun vite build
$ rimraf dist
/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash: /build/source/node_modules/.bin/rimraf: /usr/bin/env: bad interpreter: No such file or directory
error: script &quot;clean:server&quot; exited with code 126
error: script &quot;build&quot; exited with code 126</pre>
