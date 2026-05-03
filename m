From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] teleport: Use pnpm fetcherVersion 3; teleport_17: 17.7.20 -> 17.7.23; teleport_18: 18.7.2 -> 18.7.6
Date: Sun, 03 May 2026 09:40:22 +0000
Message-ID: <516062.c4365872740@nixpkgs.nixlore.dev>
In-Reply-To: <516062@nixpkgs.nixlore.dev>
References: <516062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516062#issuecomment-4365872740
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516062`
Commit: [`ab50c688eecdef0a388107157b03b4a389816d0c`](https://github.com/NixOS/nixpkgs/commit/ab50c688eecdef0a388107157b03b4a389816d0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab50c688eecdef0a388107157b03b4a389816d0c..pull/516062/head))
Merge: [`35a1b4c059b6ff15ab0a09cf0cdb1c9e23748365`](https://github.com/NixOS/nixpkgs/commit/35a1b4c059b6ff15ab0a09cf0cdb1c9e23748365)

Logs: https://github.com/JuliusFreudenberger/nixpkgs-review-gha/actions/runs/25274918728

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client

---

Error logs: `x86_64-linux`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ji4dqzmhznhdy1bpvydphd6mqb2m9nib-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

teleport_17
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/91bi6gcsiybknyfl6c8hilhvn43n1hm6-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client

---

Error logs: `aarch64-linux`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ji4dqzmhznhdy1bpvydphd6mqb2m9nib-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

teleport_17
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/91bi6gcsiybknyfl6c8hilhvn43n1hm6-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client

---

Error logs: `x86_64-darwin`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ji4dqzmhznhdy1bpvydphd6mqb2m9nib-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

teleport_17
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/91bi6gcsiybknyfl6c8hilhvn43n1hm6-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client

---

Error logs: `aarch64-darwin`

teleport
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ji4dqzmhznhdy1bpvydphd6mqb2m9nib-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>

teleport_17
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/91bi6gcsiybknyfl6c8hilhvn43n1hm6-source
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
go: go.mod requires go &gt;= 1.25.9 (running go 1.25.8; GOTOOLCHAIN=local)</pre>
