From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elftool: init at 0-unstable-2022-11-10
Date: Tue, 07 Oct 2025 19:13:50 +0000
Message-ID: <449600.c3378358366@nixpkgs.nixlore.dev>
In-Reply-To: <449600@nixpkgs.nixlore.dev>
References: <449600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449600#issuecomment-3378358366
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449600`
Commit: [`9bcdd40bd81d59f0ad517d2c769dd713e3d82376`](https://github.com/NixOS/nixpkgs/commit/9bcdd40bd81d59f0ad517d2c769dd713e3d82376) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bcdd40bd81d59f0ad517d2c769dd713e3d82376..pull/449600/head))
Merge: [`db30b01e88bef70edae196b29675edf78912aa6e`](https://github.com/NixOS/nixpkgs/commit/db30b01e88bef70edae196b29675edf78912aa6e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323118765

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elftool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elftool

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- elftool

---

Error logs: `x86_64-darwin`

elftool
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4b1y0qn1kg2cx64qr9w1iw8sm9gcgclg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
clang -o elftool.o -ffunction-sections -O3 -c elftool.cpp -I. -Werror
elftool.cpp:12:10: fatal error: &#x27;iostream&#x27; file not found
   12 | #include &lt;iostream&gt;
      |          ^~~~~~~~~~
1 error generated.
make: *** [Makefile:39: elftool.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- elftool

---

Error logs: `aarch64-darwin`

elftool
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4b1y0qn1kg2cx64qr9w1iw8sm9gcgclg-source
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
build flags: SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
clang -o elftool.o -ffunction-sections -O3 -c elftool.cpp -I. -Werror
elftool.cpp:12:10: fatal error: &#x27;iostream&#x27; file not found
   12 | #include &lt;iostream&gt;
      |          ^~~~~~~~~~
1 error generated.
make: *** [Makefile:39: elftool.o] Error 1</pre>
