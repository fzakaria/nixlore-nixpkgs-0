From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orocos-kdl: 1.5.1 -> 1.5.3
Date: Sun, 19 Oct 2025 02:51:03 +0000
Message-ID: <453384.c3419162199@nixpkgs.nixlore.dev>
In-Reply-To: <453384@nixpkgs.nixlore.dev>
References: <453384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453384#issuecomment-3419162199
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453384`
Commit: [`0b110885408c251afde49b756ec88821b0fc4ca8`](https://github.com/NixOS/nixpkgs/commit/0b110885408c251afde49b756ec88821b0fc4ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b110885408c251afde49b756ec88821b0fc4ca8..pull/453384/head))
Merge: [`c25e2ec719fe127937ef41b0a461b09ac56c5bcc`](https://github.com/NixOS/nixpkgs/commit/c25e2ec719fe127937ef41b0a461b09ac56c5bcc)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18624278774

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.pykdl
- python313Packages.pykdl

  :white_check_mark: 1 package built:

- orocos-kdl

---

Error logs: `x86_64-linux`

python312Packages.pykdl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/adq79ibbz83hym2wnfnqsxnsjqc1hrra-source
source root is source/python_orocos_kdl
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/sjzaca6y2mdifdlv3xjd1marhpqr97fd-e25a13fc5820dbca6b23d10506407bca9bcdd25f.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.pykdl
- python313Packages.pykdl

  :white_check_mark: 1 package built:

- orocos-kdl

---

Error logs: `aarch64-linux`

python312Packages.pykdl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/adq79ibbz83hym2wnfnqsxnsjqc1hrra-source
source root is source/python_orocos_kdl
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/sjzaca6y2mdifdlv3xjd1marhpqr97fd-e25a13fc5820dbca6b23d10506407bca9bcdd25f.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.pykdl
- python313Packages.pykdl

  :white_check_mark: 1 package built:

- orocos-kdl

---

Error logs: `x86_64-darwin`

python312Packages.pykdl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/adq79ibbz83hym2wnfnqsxnsjqc1hrra-source
source root is source/python_orocos_kdl
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/sjzaca6y2mdifdlv3xjd1marhpqr97fd-e25a13fc5820dbca6b23d10506407bca9bcdd25f.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.pykdl
- python313Packages.pykdl

  :white_check_mark: 1 package built:

- orocos-kdl

---

Error logs: `aarch64-darwin`

python312Packages.pykdl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/adq79ibbz83hym2wnfnqsxnsjqc1hrra-source
source root is source/python_orocos_kdl
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/sjzaca6y2mdifdlv3xjd1marhpqr97fd-e25a13fc5820dbca6b23d10506407bca9bcdd25f.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej</pre>
