From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merve: 1.0.1 -> 1.2.0
Date: Wed, 11 Mar 2026 11:36:10 +0000
Message-ID: <498786.c4038611134@nixpkgs.nixlore.dev>
In-Reply-To: <498786@nixpkgs.nixlore.dev>
References: <498786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498786#issuecomment-4038611134
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498786`
Commit: `6678950331634a7c548f2c01c6d413a6ed4c46b7`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- nodePackages_latest.node2nix
- nodePackages_latest.semver

  :white_check_mark: 8 packages built:

- balena-cli
- grok-cli
- merve
- nodejs-slim_25 (nodePackages_latest.nodejs, nodejs-slim_latest)
- nodejs-slim_25.dev (nodePackages_latest.nodejs.dev, nodejs-slim_latest.dev)
- nodejs-slim_25.libv8 (nodePackages_latest.nodejs.libv8, nodejs-slim_latest.libv8)
- nodejs-slim_25.npm (nodePackages_latest.nodejs.npm, nodejs-slim_latest.npm)
- nodejs_25 (nodejs_latest)

---

Error logs: `aarch64-darwin`

nodePackages_latest.node2nix
<pre>Adding metadata fields to: node_modules/temp/package.json
Adding metadata fields to: node_modules/temp/node_modules/mkdirp/package.json
Adding metadata fields to: node_modules/temp/node_modules/rimraf/package.json
Adding metadata fields to: node_modules/tough-cookie/package.json
Adding metadata fields to: node_modules/tunnel-agent/package.json
Adding metadata fields to: node_modules/tweetnacl/package.json
Adding metadata fields to: node_modules/typedarray/package.json
Adding metadata fields to: node_modules/uid-number/package.json
Adding metadata fields to: node_modules/uri-js/package.json
Adding metadata fields to: node_modules/util-deprecate/package.json
Adding metadata fields to: node_modules/uuid/package.json
Adding metadata fields to: node_modules/validate-npm-package-license/package.json
Adding metadata fields to: node_modules/validate-npm-package-name/package.json
Adding metadata fields to: node_modules/verror/package.json
Adding metadata fields to: node_modules/verror/node_modules/core-util-is/package.json
Adding metadata fields to: node_modules/walk/package.json
Adding metadata fields to: node_modules/wide-align/package.json
Adding metadata fields to: node_modules/wrappy/package.json
Adding metadata fields to: node_modules/yallist/package.json
/nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1819: npm: command not found</pre>

nodePackages_latest.semver
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
unpacking source archive /nix/store/ykrsvi5bjgb6z55i4cg7dqh91yps76h0-semver-7.7.1.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/kjxwhma0gqjw9jxk4w0ms2rzc76jnb94-nodejs-slim-25.8.1/bin/node&quot;
No package-lock.json file found, reconstructing...
/nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1819: npm: command not found</pre>
