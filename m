From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix version reporting
Date: Fri, 19 Dec 2025 23:39:12 +0000
Message-ID: <472525.c3677010817@nixpkgs.nixlore.dev>
In-Reply-To: <472525@nixpkgs.nixlore.dev>
References: <472525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472525#issuecomment-3677010817
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472525`
Commit: [`c47efdc28a55b6a7ef3a2a962d8806e5429f48fd`](https://github.com/NixOS/nixpkgs/commit/c47efdc28a55b6a7ef3a2a962d8806e5429f48fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c47efdc28a55b6a7ef3a2a962d8806e5429f48fd..pull/472525/head))
Merge: [`9c64a3470b56b653ff5084553520fe048203bef6`](https://github.com/NixOS/nixpkgs/commit/9c64a3470b56b653ff5084553520fe048203bef6)

Logs: https://github.com/cybardev/nixpkgs-review-action/actions/runs/20383987360

---
### `x86_64-linux`

  :x: 1 package failed to build:

- docker_25

  :white_check_mark: 29 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- gefyra
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tests.devShellTools.nixos
- winboat
- wrkflw

---

Error logs: `x86_64-linux`

docker_25
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lay8p8rcab41ibxj3ng5gnrf4y1cj2qf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/dcxskwwpi4v3mzhkfinfv5aiy5rx0w62-cli-system-plugin-dir-from-env.patch
patching file cli-plugins/manager/manager_unix.go
Hunk #1 FAILED at 2.
Hunk #2 FAILED at 12.
2 out of 2 hunks FAILED -- saving rejects to file cli-plugins/manager/manager_unix.go.rej</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- docker_25
- tests.devShellTools.nixos

  :white_check_mark: 27 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- gefyra
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- wrkflw

---

Error logs: `aarch64-linux`

docker_25
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lay8p8rcab41ibxj3ng5gnrf4y1cj2qf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/dcxskwwpi4v3mzhkfinfv5aiy5rx0w62-cli-system-plugin-dir-from-env.patch
patching file cli-plugins/manager/manager_unix.go
Hunk #1 FAILED at 2.
Hunk #2 FAILED at 12.
2 out of 2 hunks FAILED -- saving rejects to file cli-plugins/manager/manager_unix.go.rej</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- copacetic
- docker_25

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- wrkflw

---

Error logs: `x86_64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-8636-1724484074/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-8636-1724484074/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-8636-1724484074/source/test/e2e/push
buildPhase completed in 6 minutes 52 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	1.326s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	1.811s [no tests to run]
time=&quot;2025-12-19T22:49:50Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-19T22:49:50Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-19T22:49:50Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.04s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.01s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	1.666s
FAIL</pre>

docker_25
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lay8p8rcab41ibxj3ng5gnrf4y1cj2qf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/dcxskwwpi4v3mzhkfinfv5aiy5rx0w62-cli-system-plugin-dir-from-env.patch
patching file cli-plugins/manager/manager_unix.go
Hunk #1 FAILED at 2.
Hunk #2 FAILED at 12.
2 out of 2 hunks FAILED -- saving rejects to file cli-plugins/manager/manager_unix.go.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- copacetic
- docker_25

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- wrkflw

---

Error logs: `aarch64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-8239-808362120/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-8239-808362120/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-8239-808362120/source/test/e2e/push
buildPhase completed in 2 minutes 19 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	0.017s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	0.020s [no tests to run]
time=&quot;2025-12-19T22:29:11Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-19T22:29:11Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-19T22:29:11Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.00s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	0.022s
FAIL</pre>

docker_25
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lay8p8rcab41ibxj3ng5gnrf4y1cj2qf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/dcxskwwpi4v3mzhkfinfv5aiy5rx0w62-cli-system-plugin-dir-from-env.patch
patching file cli-plugins/manager/manager_unix.go
Hunk #1 FAILED at 2.
Hunk #2 FAILED at 12.
2 out of 2 hunks FAILED -- saving rejects to file cli-plugins/manager/manager_unix.go.rej</pre>
