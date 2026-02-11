From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Wed, 11 Feb 2026 12:14:51 +0000
Message-ID: <489388.c3884052092@nixpkgs.nixlore.dev>
In-Reply-To: <489388@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#issuecomment-3884052092
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489388`
Commit: [`7ee47e468b2daa9c96927f9d29b71884dd9dcbb7`](https://github.com/NixOS/nixpkgs/commit/7ee47e468b2daa9c96927f9d29b71884dd9dcbb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ee47e468b2daa9c96927f9d29b71884dd9dcbb7..pull/489388/head))
Merge: [`e7caa41019130dcf0d4f2d9a2cc01f5a45263234`](https://github.com/NixOS/nixpkgs/commit/e7caa41019130dcf0d4f2d9a2cc01f5a45263234)

Logs: https://github.com/vicgeentor/nixpkgs-review-gha/actions/runs/21904477075

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tdarr
- tdarr-node
- tdarr-server

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tdarr
- tdarr-node
- tdarr-server

---

Error logs: `aarch64-linux`

tdarr-node
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/hs583nggl9cj4iaz6q5n7fa8caiy1xdw-source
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
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
chmod: cannot access &#x27;/nix/store/26pizw38vpf7qr6q14janqlzz2903xfr-tdarr-node-2.58.02/share/tdarr-node/Tdarr_Node_Tray&#x27;: No such file or directory</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
