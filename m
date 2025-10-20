From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: 1.3.20 -> 1.3.21
Date: Mon, 20 Oct 2025 10:00:32 +0000
Message-ID: <453698.c3421352803@nixpkgs.nixlore.dev>
In-Reply-To: <453698@nixpkgs.nixlore.dev>
References: <453698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453698#issuecomment-3421352803
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453698`
Commit: [`070834ea2c44f0d8f2b6ef9d0f461267d9007a82`](https://github.com/NixOS/nixpkgs/commit/070834ea2c44f0d8f2b6ef9d0f461267d9007a82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/070834ea2c44f0d8f2b6ef9d0f461267d9007a82..pull/453698/head))
Merge: [`5e4f73e3a61f71c867598c29245821ce4984cf8f`](https://github.com/NixOS/nixpkgs/commit/5e4f73e3a61f71c867598c29245821ce4984cf8f)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18648385306

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vacuum-tube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vacuum-tube

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- vacuum-tube

---

Error logs: `x86_64-darwin`

vacuum-tube
<pre>node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/k400m590nxzdzjh3knhygrx9dvwymj0b-nodejs-22.19.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/k400m590nxzdzjh3knhygrx9dvwymj0b-nodejs-22.19.0/bin/node&quot;
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 40 seconds
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  • electron-builder  version=25.1.8 os=24.6.0
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.2.2 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=38.2.2 appOutDir=dist/linux-unpacked
  • copying Electron  source=/nix/store/yk12qzhxlhg8rbfi3y46ld07z567vg2v-electron-38.2.2/Applications destination=/nix/build/nix-10715-1097237378/source/dist/linux-unpacked
  ⨯ ENOENT: no such file or directory, rename &#x27;/nix/build/nix-10715-1097237378/source/dist/linux-unpacked/electron&#x27; -&gt; &#x27;/nix/build/nix-10715-1097237378/source/dist/linux-unpacked/vacuumtube&#x27;  failedTask=build stackTrace=Error: ENOENT: no such file or directory, rename &#x27;/nix/build/nix-10715-1097237378/source/dist/linux-unpacked/electron&#x27; -&gt; &#x27;/nix/build/nix-10715-1097237378/source/dist/linux-unpacked/vacuumtube&#x27;</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- vacuum-tube

---

Error logs: `aarch64-darwin`

vacuum-tube
<pre>node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node&quot;
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  • electron-builder  version=25.1.8 os=24.6.0
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.2.2 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=linux arch=arm64 electron=38.2.2 appOutDir=dist/linux-arm64-unpacked
  • copying Electron  source=/nix/store/vfcy9dqn561lzw5jl493zpwa9yrsb3s0-electron-38.2.2/Applications destination=/nix/build/nix-9959-1857234247/source/dist/linux-arm64-unpacked
  ⨯ ENOENT: no such file or directory, rename &#x27;/nix/build/nix-9959-1857234247/source/dist/linux-arm64-unpacked/electron&#x27; -&gt; &#x27;/nix/build/nix-9959-1857234247/source/dist/linux-arm64-unpacked/vacuumtube&#x27;  failedTask=build stackTrace=Error: ENOENT: no such file or directory, rename &#x27;/nix/build/nix-9959-1857234247/source/dist/linux-arm64-unpacked/electron&#x27; -&gt; &#x27;/nix/build/nix-9959-1857234247/source/dist/linux-arm64-unpacked/vacuumtube&#x27;</pre>
