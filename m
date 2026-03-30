From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 30 Mar 2026 19:18:06 +0000
Message-ID: <484504.c4157538723@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#issuecomment-4157538723
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484504`
Commit: [`d4ce9e6e9efab8189b7faab50ba4cc67bced7161`](https://github.com/NixOS/nixpkgs/commit/d4ce9e6e9efab8189b7faab50ba4cc67bced7161) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4ce9e6e9efab8189b7faab50ba4cc67bced7161..pull/484504/head))
Merge: [`48710380d18bd1fcde153c4ab261e93e49464a7e`](https://github.com/NixOS/nixpkgs/commit/48710380d18bd1fcde153c4ab261e93e49464a7e)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23762846794

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clipse-x11

  :white_check_mark: 1 package built:

- clipse

---

Error logs: `x86_64-linux`

clipse-x11
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/go-vgo/robotgo
vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: key/keypress_c.h: No such file or directory
   16 | #include &quot;key/keypress_c.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- clipse-x11

  :white_check_mark: 1 package built:

- clipse

---

Error logs: `aarch64-linux`

clipse-x11
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/go-vgo/robotgo
vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: key/keypress_c.h: No such file or directory
   16 | #include &quot;key/keypress_c.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- clipse
- clipse-x11

---

Error logs: `x86_64-darwin`

clipse
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/go-vgo/robotgo
vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: &#x27;key/keypress_c.h&#x27; file not found
   16 | #include &quot;key/keypress_c.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
1 error generated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- clipse
- clipse-x11

---

Error logs: `aarch64-darwin`

clipse
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/go-vgo/robotgo
vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: &#x27;key/keypress_c.h&#x27; file not found
   16 | #include &quot;key/keypress_c.h&quot;
      |          ^~~~~~~~~~~~~~~~~~
1 error generated.</pre>

clipse-x11
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/go-vgo/robotgo
vendor/github.com/go-vgo/robotgo/robotgo.go:47:10: fatal error: &#x27;screen/goScreen.h&#x27; file not found
   47 | #include &quot;screen/goScreen.h&quot;
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.</pre>
