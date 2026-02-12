From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Thu, 12 Feb 2026 07:57:49 +0000
Message-ID: <489388.c3889215171@nixpkgs.nixlore.dev>
In-Reply-To: <489388@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#issuecomment-3889215171
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489388`
Commit: [`76533a474c6acff05ab5684d8f7f410944502319`](https://github.com/NixOS/nixpkgs/commit/76533a474c6acff05ab5684d8f7f410944502319) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76533a474c6acff05ab5684d8f7f410944502319..pull/489388/head))
Merge: [`0788284874876a2453f464d5a14e042d5ba727ca`](https://github.com/NixOS/nixpkgs/commit/0788284874876a2453f464d5a14e042d5ba727ca)

Logs: https://github.com/vicgeentor/nixpkgs-review-gha/actions/runs/21938038210

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tdarr
- tdarr-node
- tdarr-server

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tdarr
- tdarr-node
- tdarr-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tdarr
- tdarr-node
- tdarr-server

---

Error logs: `x86_64-darwin`

tdarr-node
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/k84598xc0xq7mwrm4nrmhvh64i27qihq-source</pre>

tdarr-server
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/y01pxrqbfhgjbsnwj9g3c2gq865cjhbw-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/c1gn5cs7ziwq98gxv38v3mpars797spl-stdenv-darwin/setup: line 273: --set-default: command not found</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tdarr
- tdarr-node
- tdarr-server

---

Error logs: `aarch64-darwin`

tdarr-server
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/hqkr2sbgmq0rl5d2wklqhnb99hmws8q7-source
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
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/kadgci668drg4iadff84lqr2dxx1x838-stdenv-darwin/setup: line 273: --set-default: command not found</pre>
