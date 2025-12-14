From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] claude-code-router: init at 1.0.59
Date: Sun, 14 Dec 2025 08:51:29 +0000
Message-ID: <451645.c3650495937@nixpkgs.nixlore.dev>
In-Reply-To: <451645@nixpkgs.nixlore.dev>
References: <451645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451645#issuecomment-3650495937
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451645`
Commit: `70c4cabbdc44fd078cd1c0ca7e78b6c1ef5fd917`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- claude-code-router

---

Error logs: `x86_64-linux`

claude-code-router
<pre>Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }

  dist/cli.js  3.4mb ⚠️

⚡ Done in 333ms
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59
shrinking /nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59/bin/ccr
checking for references to /build/ in /nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59...
patching script interpreter paths in /nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59
/nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59/lib/claude-code-router/dist/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hkvwiwp6vdy0z1yqq5giinvbxj4h8516-nodejs-24.11.1/bin/node&quot;
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: /nix/store/awrrzikgqx49qd5lba9l27nznas485ka-claude-code-router-1.0.59/bin/claude-code-router was not found, or is not an executable</pre>
