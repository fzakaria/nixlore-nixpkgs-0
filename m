From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: fix missing builtin directory
Date: Tue, 14 Apr 2026 18:00:17 +0000
Message-ID: <509482.c4246064984@nixpkgs.nixlore.dev>
In-Reply-To: <509482@nixpkgs.nixlore.dev>
References: <509482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509482#issuecomment-4246064984
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509482`
Commit: `088c4e280379490688215a78340fff37f77578c7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ols

---

Error logs: `x86_64-linux`

ols
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in build.sh odinfmt.sh
build.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
odinfmt.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
./build.sh: line 4: git: command not found
/build/source/src/common/util.odin(8:1) Syntax Error: Path does not exist: core:os/os2
	import &quot;core:os/os2&quot;
	^

Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;ols&#x27;: No such file or directory
install: cannot stat &#x27;odinfmt&#x27;: No such file or directory</pre>
