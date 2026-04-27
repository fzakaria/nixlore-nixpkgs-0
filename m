From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Mon, 27 Apr 2026 20:50:19 +0000
Message-ID: <508733.c4330359163@nixpkgs.nixlore.dev>
In-Reply-To: <508733@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#issuecomment-4330359163
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508733`
Commit: [`8d0efdad7b8b0fdf801cbb05a60f8ee8ecd961e4`](https://github.com/NixOS/nixpkgs/commit/8d0efdad7b8b0fdf801cbb05a60f8ee8ecd961e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d0efdad7b8b0fdf801cbb05a60f8ee8ecd961e4..pull/508733/head))
Merge: [`093efffa6b6b74dac12bf6de51b9e21778a56010`](https://github.com/NixOS/nixpkgs/commit/093efffa6b6b74dac12bf6de51b9e21778a56010)

Logs: https://github.com/Gigahawk/nixpkgs-review-gha/actions/runs/25017995556

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprcap

---

Error logs: `x86_64-linux`

hyprcap
<pre>unpacking source archive /nix/store/j4z2n93a203jjk4gkymwqdl6l9vb5wjp-source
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
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
mkdir -p &quot;bin&quot;
Hyprcap version:
chmod +x &quot;bin/hyprcap&quot;
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1765: runhook: command not found</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprcap

---

Error logs: `aarch64-linux`

hyprcap
<pre>unpacking source archive /nix/store/j4z2n93a203jjk4gkymwqdl6l9vb5wjp-source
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
build flags: SHELL=/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash
mkdir -p &quot;bin&quot;
Hyprcap version:
chmod +x &quot;bin/hyprcap&quot;
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/56xv8m65vq7hd4c7y02a336xizy1js3h-stdenv-linux/setup: line 1765: runhook: command not found</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
