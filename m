From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.0.2 -> 5.1.3
Date: Mon, 27 Apr 2026 14:54:06 +0000
Message-ID: <514032.c4327982179@nixpkgs.nixlore.dev>
In-Reply-To: <514032@nixpkgs.nixlore.dev>
References: <514032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514032#issuecomment-4327982179
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514032`
Commit: [`b9a2cf2eda6f94e1b1161617d83ea154d20b7ae9`](https://github.com/NixOS/nixpkgs/commit/b9a2cf2eda6f94e1b1161617d83ea154d20b7ae9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9a2cf2eda6f94e1b1161617d83ea154d20b7ae9..pull/514032/head))
Merge: [`716e4e98439d5cd45f000e4052aed0a7e4e187bb`](https://github.com/NixOS/nixpkgs/commit/716e4e98439d5cd45f000e4052aed0a7e4e187bb)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/24999025021

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- clickable
- clickable.dist
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- pipework
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- tests.devShellTools.nixos
- winboat
- wrkflw

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 30 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- charliecloud
- clickable
- clickable.dist
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- pipework
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- copacetic
- devcontainer

  :white_check_mark: 24 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- clickable
- clickable.dist
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- wrkflw

---

Error logs: `x86_64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-14384-2895984192/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-14384-2895984192/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-14384-2895984192/source/test/e2e/push
buildPhase completed in 9 minutes 3 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	1.746s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	2.889s [no tests to run]
time=&quot;2026-04-27T14:25:02Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2026-04-27T14:25:02Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2026-04-27T14:25:02Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.03s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.01s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	3.820s
FAIL</pre>

devcontainer
<pre>gyp info spawn args &#x27;--generator-output&#x27;,
gyp info spawn args &#x27;build&#x27;,
gyp info spawn args &#x27;-Goutput_dir=.&#x27;
gyp info spawn args ]
gyp: No Xcode or CLT version detected!
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/lxd561zgr8zrv0q92mbr9cmy4kr3lkgk-node-gyp-12.3.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:508:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:294:12)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node&quot; &quot;/nix/store/lxd561zgr8zrv0q92mbr9cmy4kr3lkgk-node-gyp-12.3.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-14384-2895984193/source/node_modules/node-pty
gyp ERR! node -v v24.14.1
gyp ERR! node-gyp -v v12.3.0
gyp ERR! $npm_package_name node-pty
gyp ERR! $npm_package_version 1.0.0
gyp ERR! not ok
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- copacetic

  :white_check_mark: 25 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- clickable
- clickable.dist
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- wrkflw

---

Error logs: `aarch64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-4384-2085916270/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-4384-2085916270/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-4384-2085916270/source/test/e2e/push
buildPhase completed in 2 minutes 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	0.031s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	0.019s [no tests to run]
time=&quot;2026-04-27T14:05:38Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2026-04-27T14:05:38Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2026-04-27T14:05:38Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.00s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	0.024s
FAIL</pre>
