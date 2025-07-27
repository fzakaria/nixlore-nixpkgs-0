From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Sun, 27 Jul 2025 17:20:41 +0000
Message-ID: <428701.c3124552197@nixpkgs.nixlore.dev>
In-Reply-To: <428701@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#issuecomment-3124552197
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428701`
Commit: `d194ed9fd39c2aa7b4adc986f31f765b23e6126b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kanban-bash

---

Error logs: `x86_64-linux`

kanban-bash
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w5p3nzihhad8lsiwxn5y5wglvdxh2zq8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
test-1-kanbanfile_does_not_exist
+ KANBANFILE=foo
+ /nix/store/jgz17wh24yg7f3mh7aaxxxpndc846958-kanban.bash-0-unstable-2024-10-17/bin/kanban
+ grep -E '(foo|does not exist)'
/nix/store/jgz17wh24yg7f3mh7aaxxxpndc846958-kanban.bash-0-unstable-2024-10-17/bin/kanban: /nix/store/jgz17wh24yg7f3mh7aaxxxpndc846958-kanban.bash-0-unstable-2024-10-17/bin/.kanban-wrapped: /usr/bin/env: bad interpreter: No such file or directory</pre>
