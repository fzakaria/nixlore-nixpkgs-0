From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Wed, 31 Dec 2025 22:42:00 +0000
Message-ID: <463627.c3702986795@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3702986795
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`a4c71275ee6a2702882cc7eef549bc88976ff953`](https://github.com/NixOS/nixpkgs/commit/a4c71275ee6a2702882cc7eef549bc88976ff953) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4c71275ee6a2702882cc7eef549bc88976ff953..pull/463627/head))
Merge: [`52a6d2fcf9e71f4e30ada2e34b600b9d6561188a`](https://github.com/NixOS/nixpkgs/commit/52a6d2fcf9e71f4e30ada2e34b600b9d6561188a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20628216371

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `x86_64-darwin`

c-ascii-render
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ddxxigbjkpya7bmd403g2djsrfsrx8g9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash
mkdir -p build/obj
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
error: unknown -Werror warning specifier: &#x27;-Wno-error-D_DARWIN_C_SOURCE&#x27; [-Werror,-Wunknown-warning-option]
make: *** [Makefile:43: build/obj/audio.o] Error 1</pre>
