From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 2.39.4 -> 5.0.0
Date: Sun, 05 Oct 2025 23:54:46 +0000
Message-ID: <448898.c3369527447@nixpkgs.nixlore.dev>
In-Reply-To: <448898@nixpkgs.nixlore.dev>
References: <448898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448898#issuecomment-3369527447
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448898`
Commit: [`4b065b6f7d39af19f18e5446cc5aa3fb365c4a0f`](https://github.com/NixOS/nixpkgs/commit/4b065b6f7d39af19f18e5446cc5aa3fb365c4a0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b065b6f7d39af19f18e5446cc5aa3fb365c4a0f..pull/448898/head))
Merge: [`0c04c42764b2ba9c2394ff9bcedf75e678c72d71`](https://github.com/NixOS/nixpkgs/commit/0c04c42764b2ba9c2394ff9bcedf75e678c72d71)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18265243893

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist

  :white_check_mark: 26 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- copacetic
- devcontainer
- docker (docker_28)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tests.devShellTools.nixos
- wrkflw

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 27 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- copacetic
- devcontainer
- docker (docker_28)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- copacetic

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client, docker_28)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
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
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-16220-775491724/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-16220-775491724/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-16220-775491724/source/test/e2e/push
buildPhase completed in 8 minutes 37 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	1.261s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	1.436s [no tests to run]
time=&quot;2025-10-05T23:08:34Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-10-05T23:08:34Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-10-05T23:08:34Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.00s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	1.088s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- copacetic

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client, docker_28)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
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
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-4718-1606043266/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-4718-1606043266/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-4718-1606043266/source/test/e2e/push
buildPhase completed in 2 minutes 25 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	0.020s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	0.025s [no tests to run]
time=&quot;2025-10-05T22:46:23Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-10-05T22:46:23Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-10-05T22:46:23Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.01s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	0.051s
FAIL</pre>
