From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhtbsign: init at 0-unstable-2022-11-10
Date: Tue, 07 Oct 2025 19:28:57 +0000
Message-ID: <449597.c3378420006@nixpkgs.nixlore.dev>
In-Reply-To: <449597@nixpkgs.nixlore.dev>
References: <449597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449597#issuecomment-3378420006
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449597`
Commit: [`9455379a836e91a822f1439cb8cd4b461d7385b9`](https://github.com/NixOS/nixpkgs/commit/9455379a836e91a822f1439cb8cd4b461d7385b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9455379a836e91a822f1439cb8cd4b461d7385b9..pull/449597/head))
Merge: [`d21c46762206bb0470126a89e3bc2ba93fdfa39d`](https://github.com/NixOS/nixpkgs/commit/d21c46762206bb0470126a89e3bc2ba93fdfa39d)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323137364

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dhtbsign

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dhtbsign

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dhtbsign

---

Error logs: `x86_64-darwin`

dhtbsign
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6w704p2z8ih2gzfhs1dl65jvikcxbk1v-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
clang -o dhtbsign.o -ffunction-sections -O3 -c dhtbsign.c -I. -Werror
error: unknown warning option &#x27;-Werror=stringop-overflow&#x27;; did you mean &#x27;-Werror=shift-overflow&#x27;? [-Werror,-Wunknown-warning-option]
make: *** [Makefile:42: dhtbsign.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dhtbsign

---

Error logs: `aarch64-darwin`

dhtbsign
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6w704p2z8ih2gzfhs1dl65jvikcxbk1v-source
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
clang -o dhtbsign.o -ffunction-sections -O3 -c dhtbsign.c -I. -Werror
error: unknown warning option &#x27;-Werror=stringop-overflow&#x27;; did you mean &#x27;-Werror=shift-overflow&#x27;? [-Werror,-Wunknown-warning-option]
make: *** [Makefile:42: dhtbsign.o] Error 1</pre>
