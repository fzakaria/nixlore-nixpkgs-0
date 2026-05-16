From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: 25.0.0 -> 25.0.2
Date: Sat, 16 May 2026 21:53:33 +0000
Message-ID: <521095.c4468306071@nixpkgs.nixlore.dev>
In-Reply-To: <521095@nixpkgs.nixlore.dev>
References: <521095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521095#issuecomment-4468306071
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521095`
Commit: `d6b75cd1507dfce64d7b32b06bca8224307074da`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- jextract
- mediathekview

  :white_check_mark: 15 packages built:

- charles (charles5)
- freerouting
- hmcl
- jdk25 (javaPackages.compiler.openjdk25, jdk25_headless, openjdk25, openjdk25_headless, zulu25)
- jenkins
- jre25_minimal
- komga
- modrinth-app
- pkl-lsp
- prismlauncher
- scli
- signal-cli
- stirling-pdf
- stirling-pdf-desktop
- weasis

---

Error logs: `aarch64-darwin`

jextract
<pre>&gt; Task :classes
&gt; Task :jar

&gt; Task :createJextractJmod FAILED
Error: path not found: /private/tmp/nix-build-jextract-unstable-2025-05-08.drv-0/source/build/jmod_inputs/libs

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:createJextractJmod&#x27;.
&gt; Process &#x27;command &#x27;/nix/store/45508jfqw7vrz8mvb5dghln4r5p2pa2l-zulu-ca-jdk-25.0.2/bin/jmod&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 8s
5 actionable tasks: 5 executed</pre>

mediathekview
<pre>Running phase: patchPhase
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
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /private/tmp/nix-build-mediathekview-14.4.2.drv-0/ in /nix/store/c0pi8nixicxallgvmm75wxmfwzg78g29-mediathekview-14.4.2...
patching script interpreter paths in /nix/store/c0pi8nixicxallgvmm75wxmfwzg78g29-mediathekview-14.4.2
stripping (with command strip and flags -S) in  /nix/store/c0pi8nixicxallgvmm75wxmfwzg78g29-mediathekview-14.4.2/lib /nix/store/c0pi8nixicxallgvmm75wxmfwzg78g29-mediathekview-14.4.2/bin
making symlink relative: /nix/store/c0pi8nixicxallgvmm75wxmfwzg78g29-mediathekview-14.4.2/bin/MediathekView
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }</pre>
