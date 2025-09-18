From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Thu, 18 Sep 2025 03:57:44 +0000
Message-ID: <428701.c3305331876@nixpkgs.nixlore.dev>
In-Reply-To: <428701@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#issuecomment-3305331876
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428701`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17817455000

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kanban-bash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kanban-bash

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kanban-bash

---

Error logs: `x86_64-darwin`

kanban-bash
<pre>
https://github.com/abathur/resholve/issues/28
Overwrote &#x27;/nix/store/d14l1ms0ss162mszx76b0vdx6ms2h1dx-kanban.bash-0-unstable-2025-09-16/bin/kanban&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-build-kanban.bash-0-unstable-2025-09-16.drv-3775-734802301/ in /nix/store/d14l1ms0ss162mszx76b0vdx6ms2h1dx-kanban.bash-0-unstable-2025-09-16...
patching script interpreter paths in /nix/store/d14l1ms0ss162mszx76b0vdx6ms2h1dx-kanban.bash-0-unstable-2025-09-16
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
test-1-kanbanfile_does_not_exist
test-10-change-status
test-11-init
test-12-migrate-config
test-2-empty-kanbanfile
test-3-add-items
test-4-list-items
test-5-1-change-status</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kanban-bash

---

Error logs: `aarch64-darwin`

kanban-bash
<pre>
https://github.com/abathur/resholve/issues/28
Overwrote &#x27;/nix/store/kvhw72p25q9vdhar230g6z027yz23m9q-kanban.bash-0-unstable-2025-09-16/bin/kanban&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-build-kanban.bash-0-unstable-2025-09-16.drv-9729-3432124846/ in /nix/store/kvhw72p25q9vdhar230g6z027yz23m9q-kanban.bash-0-unstable-2025-09-16...
patching script interpreter paths in /nix/store/kvhw72p25q9vdhar230g6z027yz23m9q-kanban.bash-0-unstable-2025-09-16
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
test-1-kanbanfile_does_not_exist
test-10-change-status
test-11-init
test-12-migrate-config
test-2-empty-kanbanfile
test-3-add-items
test-4-list-items
test-5-1-change-status</pre>
