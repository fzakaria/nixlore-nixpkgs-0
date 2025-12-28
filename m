From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] sleuthkit: fix build with gcc 15
Date: Sun, 28 Dec 2025 10:03:59 +0000
Message-ID: <474595.r3614614873@nixpkgs.nixlore.dev>
In-Reply-To: <474595@nixpkgs.nixlore.dev>
References: <474595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474595#pullrequestreview-3614614873
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474595`
Commit: `57ea42dc474d0f90c02f78e5676c70e9bf6e58fd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- autopsy

  :white_check_mark: 7 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- nixpkgs-manual
- sleuthkit

---

Error logs: `x86_64-linux`

autopsy
<pre>source root is source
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
---------------------------------------------
Checking prerequisites and preparing autopsy:
---------------------------------------------
/nix/store/vc40vb8ql034wk0lgbvrd7nc2ip88gd2-autopsy-4.21.0 /build/source
Checking for PhotoRec...Checking for Java...Checking for Sleuth Kit Java bindings...ERROR: sleuthkit-4.12.1.jar not found in /usr/share/java/, /usr/local/share/java/, or the environment variable: &#x27;TSK_JAVA_LIB_PATH&#x27;: &quot;/nix/store/b6w5lchhr4m2rh3hhmbsjfz29flgm9bj-sleuthkit-4.14.0/share/java&quot;.
Please install the Sleuth Kit Java bindings file.
See https://github.com/sleuthkit/sleuthkit/releases.</pre>

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
