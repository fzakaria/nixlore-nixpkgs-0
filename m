From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] teleport_18: 18.3.2 -> 18.6.1; teleport_17: 17.7.9 -> 17.7.12
Date: Mon, 29 Dec 2025 13:05:54 +0000
Message-ID: <475023.c3696472392@nixpkgs.nixlore.dev>
In-Reply-To: <475023@nixpkgs.nixlore.dev>
References: <475023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475023#issuecomment-3696472392
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475023`
Commit: [`d499944a86d8a98ea097c1c4331a911a78b6ca70`](https://github.com/NixOS/nixpkgs/commit/d499944a86d8a98ea097c1c4331a911a78b6ca70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d499944a86d8a98ea097c1c4331a911a78b6ca70..pull/475023/head))
Merge: [`66402c20357afe97febc2822b163d7113fe2673f`](https://github.com/NixOS/nixpkgs/commit/66402c20357afe97febc2822b163d7113fe2673f)

Logs: https://github.com/JuliusFreudenberger/nixpkgs-review-gha/actions/runs/20572832552

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_18
- teleport_18.client

---

Error logs: `x86_64-linux`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s8qgwqwqzkrpr293ifvqg37yf3iiv6a1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 47 (offset 6 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 58 (offset 6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

teleport_18
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xgsz6pmma5vavgypc5m1bdab2zbps11f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 45 (offset 4 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 57 (offset 5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_18
- teleport_18.client

---

Error logs: `aarch64-linux`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s8qgwqwqzkrpr293ifvqg37yf3iiv6a1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 47 (offset 6 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 58 (offset 6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

teleport_18
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xgsz6pmma5vavgypc5m1bdab2zbps11f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 45 (offset 4 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 57 (offset 5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_18
- teleport_18.client

---

Error logs: `x86_64-darwin`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s8qgwqwqzkrpr293ifvqg37yf3iiv6a1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 47 (offset 6 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 58 (offset 6 lines).
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

teleport_18
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xgsz6pmma5vavgypc5m1bdab2zbps11f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 45 (offset 4 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 57 (offset 5 lines).
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_18
- teleport_18.client

---

Error logs: `aarch64-darwin`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s8qgwqwqzkrpr293ifvqg37yf3iiv6a1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 47 (offset 6 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 58 (offset 6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>

teleport_18
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xgsz6pmma5vavgypc5m1bdab2zbps11f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zkmpw8narljg04gy8hf3nbwb57sbp0dw-0001-fix-add-nix-path-to-exec-env.patch
patching file lib/srv/exec.go
Hunk #1 succeeded at 45 (offset 4 lines).
applying patch /nix/store/mvnrpyz9l9b2vcvymkwspgg4awyqlzdh-rdpclient.patch
patching file lib/srv/desktop/rdp/rdpclient/client.go
Hunk #1 succeeded at 57 (offset 5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./tool/tbot
go: go.mod requires go &gt;= 1.24.11 (running go 1.24.10; GOTOOLCHAIN=local)</pre>
