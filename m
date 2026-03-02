From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Mon, 02 Mar 2026 21:27:37 +0000
Message-ID: <458819.c3987008967@nixpkgs.nixlore.dev>
In-Reply-To: <458819@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#issuecomment-3987008967
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458819`
Commit: [`69d4ea04a54b5727c53a41fe020276cfdf71f816`](https://github.com/NixOS/nixpkgs/commit/69d4ea04a54b5727c53a41fe020276cfdf71f816) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69d4ea04a54b5727c53a41fe020276cfdf71f816..pull/458819/head))
Merge: [`de325c910bfaf99616f4d93f56cbec9e56fa1c7d`](https://github.com/NixOS/nixpkgs/commit/de325c910bfaf99616f4d93f56cbec9e56fa1c7d)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/22596215610

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- udpipe1

---
### `aarch64-linux`

  :x: 1 package failed to build:

- udpipe1

---

Error logs: `aarch64-linux`

udpipe1
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7ymhyqqy8cdgi2qd5wdg5i8zwjsk88gx-source
source root is source/src
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Makefile.builtem:44: *** Architecture aarch64 is currently not supported on platform linux-gcc.  Stop.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- udpipe1

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- udpipe1
