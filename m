From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.1.3 -> 5.1.4
Date: Thu, 21 May 2026 13:50:33 +0000
Message-ID: <522369.c4508914350@nixpkgs.nixlore.dev>
In-Reply-To: <522369@nixpkgs.nixlore.dev>
References: <522369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522369#issuecomment-4508914350
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522369`
Commit: [`67bc53f7a82551462ad251b9b2c5b1f47481da1b`](https://github.com/NixOS/nixpkgs/commit/67bc53f7a82551462ad251b9b2c5b1f47481da1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67bc53f7a82551462ad251b9b2c5b1f47481da1b..pull/522369/head))
Merge: [`e38f392e7d98ba60855148bb66c15977c5c51496`](https://github.com/NixOS/nixpkgs/commit/e38f392e7d98ba60855148bb66c15977c5c51496)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/26227505407

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- airlift
- arion
- charliecloud
- clickable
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
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- winboat
- wrkflw

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- airlift
- arion
- charliecloud
- clickable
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
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- devcontainer

  :white_check_mark: 18 packages built:

- airlift
- arion
- clickable
- copacetic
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
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw

---

devcontainer
<pre>gyp info spawn args &#x27;--generator-output&#x27;,
gyp info spawn args &#x27;build&#x27;,
gyp info spawn args &#x27;-Goutput_dir=.&#x27;
gyp info spawn args ]
gyp: No Xcode or CLT version detected!
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/5njcqc1pn7wvw8kgshqr16xvhdnngwfs-node-gyp-12.3.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:509:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:295:12)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node&quot; &quot;/nix/store/5njcqc1pn7wvw8kgshqr16xvhdnngwfs-node-gyp-12.3.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-5014-3101683237/source/node_modules/node-pty
gyp ERR! node -v v24.15.0
gyp ERR! node-gyp -v v12.3.0
gyp ERR! $npm_package_name node-pty
gyp ERR! $npm_package_version 1.0.0
gyp ERR! not ok
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 19 packages built:

- airlift
- arion
- clickable
- copacetic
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
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw
