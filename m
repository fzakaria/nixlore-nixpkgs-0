From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.13.1 -> 10.14.0
Date: Sat, 02 Aug 2025 09:00:36 +0000
Message-ID: <430304.c3146375757@nixpkgs.nixlore.dev>
In-Reply-To: <430304@nixpkgs.nixlore.dev>
References: <430304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430304#issuecomment-3146375757
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430304`
Commit: `70abd640060099d2252e78a55e4656dd6e209f73`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- openlist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 40 packages built:

- authelia
- bash-language-server
- fedistar
- folo
- froide-govplan
- froide-govplan.dist
- gale
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- legcord
- memos
- moonlight
- n8n
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- podman-desktop
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- signal-desktop
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vue-language-server
- webcord-vencord
- youtube-music
- zipline

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/q3i0zi92gzdiwrp6nn1hrappm9zdrikg-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/q3i0zi92gzdiwrp6nn1hrappm9zdrikg-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

openlist
<pre>    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:48: task is running
    task_test.go:61: task status not canceled: canceling
time="2025-08-02T08:43:52Z" level=error msg="error [test error\ngithub.com/OpenListTeam/OpenList/v4/pkg/task.TestTask_Retry.func2\n\t/build/source/pkg/task/task_test.go:75\ngithub.com/OpenListTeam/OpenList/v4/pkg/task.(*Task[...]).run\n\t/build/source/pkg/task/task.go:82\ngithub.com/OpenListTeam/OpenList/v4/pkg/task.(*Manager[...]).do.func1\n\t/build/source/pkg/task/manager.go:33\nruntime.goexit\n\t/nix/store/y4awwzp30ka130wmjrpaqjmjdf9p010w-go-1.24.5/share/go/src/runtime/asm_amd64.s:1700] while run task [test]"
FAIL
FAIL	github.com/OpenListTeam/OpenList/v4/pkg/task	1.126s
FAIL</pre>
