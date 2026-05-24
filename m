From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kulala-core: init at 0.6.0; vimPlugins.kulala-nvim: 5.3.4 -> 6.1.0
Date: Sun, 24 May 2026 19:52:05 +0000
Message-ID: <523733.c4529794445@nixpkgs.nixlore.dev>
In-Reply-To: <523733@nixpkgs.nixlore.dev>
References: <523733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523733#issuecomment-4529794445
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523733`
Commit: `21c9f9eb1b382fbc1df7e4ad2e262fbaf76d04a1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kulala-core

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kulala-core

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- kulala-core

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- kulala-core

---

kulala-core
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  [67ms]  bundle  207 modules
 [412ms] compile  dist/kulala-core
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/5w4s0z8cyfx2frs9n739f5d5wq7d43gx-kulala-core-0.6.0
shrinking /nix/store/5w4s0z8cyfx2frs9n739f5d5wq7d43gx-kulala-core-0.6.0/bin/.kulala-core-wrapped
checking for references to /build/ in /nix/store/5w4s0z8cyfx2frs9n739f5d5wq7d43gx-kulala-core-0.6.0...
patching script interpreter paths in /nix/store/5w4s0z8cyfx2frs9n739f5d5wq7d43gx-kulala-core-0.6.0
stripping (with command strip and flags -S -p) in  /nix/store/5w4s0z8cyfx2frs9n739f5d5wq7d43gx-kulala-core-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }</pre>

---

kulala-core
<pre>source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
 [103ms]  bundle  207 modules
 [291ms] compile  dist/kulala-core
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/ar2k8cvwapd7jpjdip4gvcpgybwb671n-kulala-core-0.6.0
shrinking /nix/store/ar2k8cvwapd7jpjdip4gvcpgybwb671n-kulala-core-0.6.0/bin/.kulala-core-wrapped
checking for references to /build/ in /nix/store/ar2k8cvwapd7jpjdip4gvcpgybwb671n-kulala-core-0.6.0...
patching script interpreter paths in /nix/store/ar2k8cvwapd7jpjdip4gvcpgybwb671n-kulala-core-0.6.0
stripping (with command strip and flags -S -p) in  /nix/store/ar2k8cvwapd7jpjdip4gvcpgybwb671n-kulala-core-0.6.0/bin
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}</pre>
