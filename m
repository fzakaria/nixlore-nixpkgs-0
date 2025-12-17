From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Wed, 17 Dec 2025 16:52:59 +0000
Message-ID: <471715.c3666250117@nixpkgs.nixlore.dev>
In-Reply-To: <471715@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#issuecomment-3666250117
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471715`
Commit: [`1630b70d64afb1c964c847f6576059c8dbdb23d0`](https://github.com/NixOS/nixpkgs/commit/1630b70d64afb1c964c847f6576059c8dbdb23d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1630b70d64afb1c964c847f6576059c8dbdb23d0..pull/471715/head))
Merge: [`2e68aed9d8d04f8309ea96300ed67956745a8a94`](https://github.com/NixOS/nixpkgs/commit/2e68aed9d8d04f8309ea96300ed67956745a8a94)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/20310504654

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dragonfly-reverb

---

Error logs: `x86_64-linux`

dragonfly-reverb
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/gw5lxksp1c4f7b2c0zif3ah1r9nz30yd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in dpf/utils/generate-ttl.sh
dpf/utils/generate-ttl.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
substituteStream() in derivation dragonfly-reverb-3.2.10: ERROR: pattern TARGETS\ =\ jack\ lv2_sep\ vst3\ clap doesn&#x27;t match anything in file &#x27;plugins/dragonfly-early-reflections/Makefile&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dragonfly-reverb

---

Error logs: `aarch64-linux`

dragonfly-reverb
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/gw5lxksp1c4f7b2c0zif3ah1r9nz30yd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in dpf/utils/generate-ttl.sh
dpf/utils/generate-ttl.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash&quot;
substituteStream() in derivation dragonfly-reverb-3.2.10: ERROR: pattern TARGETS\ =\ jack\ lv2_sep\ vst3\ clap doesn&#x27;t match anything in file &#x27;plugins/dragonfly-early-reflections/Makefile&#x27;</pre>
