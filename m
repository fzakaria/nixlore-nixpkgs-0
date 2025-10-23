From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] victoriametrics: 1.127.0 -> 1.128.0
Date: Thu, 23 Oct 2025 05:53:30 +0000
Message-ID: <454778.c3435272606@nixpkgs.nixlore.dev>
In-Reply-To: <454778@nixpkgs.nixlore.dev>
References: <454778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454778#issuecomment-3435272606
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454778`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/18738850290

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- victoriametrics
- vmagent

---

Error logs: `x86_64-linux`

victoriametrics
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/victoria-metrics
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

vmagent
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/vmagent
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- victoriametrics
- vmagent

---

Error logs: `aarch64-linux`

victoriametrics
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/victoria-metrics
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

vmagent
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/vmagent
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- victoriametrics
- vmagent

---

Error logs: `x86_64-darwin`

victoriametrics
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/victoria-metrics
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

vmagent
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/vmagent
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- victoriametrics
- vmagent

---

Error logs: `aarch64-darwin`

victoriametrics
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/victoria-metrics
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

vmagent
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/a0n5pfzi4p1i14bmmx6f2ymfg1pxawh5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./app/vmagent
go: github.com/VictoriaMetrics/VictoriaLogs in vendor/modules.txt requires go &gt;= 1.25.2 (running go 1.24.6; GOTOOLCHAIN=local)</pre>
