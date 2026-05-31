From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] servo: 0.1.0 -> 0.2.0
Date: Sun, 31 May 2026 13:02:24 +0000
Message-ID: <526329.c4586762448@nixpkgs.nixlore.dev>
In-Reply-To: <526329@nixpkgs.nixlore.dev>
References: <526329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526329#issuecomment-4586762448
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526329`
Commit: [`30409e1cf24de5649a4c7ea1185e05bdeec2ae52`](https://github.com/NixOS/nixpkgs/commit/30409e1cf24de5649a4c7ea1185e05bdeec2ae52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30409e1cf24de5649a4c7ea1185e05bdeec2ae52..pull/526329/head))
Merge: [`b617873165944b200d801b27f061c3bc73aba3b4`](https://github.com/NixOS/nixpkgs/commit/b617873165944b200d801b27f061c3bc73aba3b4)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26713242671

---
### `x86_64-linux`

  :x: 1 package failed to build:

- servo

---

Error logs: `x86_64-linux`

servo
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  ecolor@0.34.1 requires rustc 1.92
  egui@0.34.1 requires rustc 1.92
  egui-winit@0.34.1 requires rustc 1.92
  egui_glow@0.34.1 requires rustc 1.92
  emath@0.34.1 requires rustc 1.92
  epaint@0.34.1 requires rustc 1.92
  epaint_default_fonts@0.34.1 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- servo

---

Error logs: `aarch64-linux`

servo
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release --features=servo-allocator/use-system-allocator
error: rustc 1.91.1 is not supported by the following packages:
  ecolor@0.34.1 requires rustc 1.92
  egui@0.34.1 requires rustc 1.92
  egui-winit@0.34.1 requires rustc 1.92
  egui_glow@0.34.1 requires rustc 1.92
  emath@0.34.1 requires rustc 1.92
  epaint@0.34.1 requires rustc 1.92
  epaint_default_fonts@0.34.1 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>
