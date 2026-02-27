From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.9 -> 1.3.10
Date: Fri, 27 Feb 2026 00:58:30 +0000
Message-ID: <494267.c3970114998@nixpkgs.nixlore.dev>
In-Reply-To: <494267@nixpkgs.nixlore.dev>
References: <494267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494267#issuecomment-3970114998
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494267`
Commit: [`3f0336406035444b4a24b942788334af5f906259`](https://github.com/NixOS/nixpkgs/commit/3f0336406035444b4a24b942788334af5f906259) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f0336406035444b4a24b942788334af5f906259..pull/494267/head))
Merge: [`776c7572b31d3dd8fb06ec45bfd9f468b3f6bcec`](https://github.com/NixOS/nixpkgs/commit/776c7572b31d3dd8fb06ec45bfd9f468b3f6bcec)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/22458973679

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- convertx
- gitlab-duo
- swagger-typescript-api

  :white_check_mark: 12 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- duplicati
- equibop
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
- surrealist
- windmill

---

Error logs: `x86_64-linux`

gitlab-duo
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/4jx3ldmg4lv78ng9f320y08khfj16hps-gitlab-duo-8.67.0
shrinking /nix/store/4jx3ldmg4lv78ng9f320y08khfj16hps-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/4jx3ldmg4lv78ng9f320y08khfj16hps-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/4jx3ldmg4lv78ng9f320y08khfj16hps-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/4jx3ldmg4lv78ng9f320y08khfj16hps-gitlab-duo-8.67.0/bin/duo --version
323003 |   }
323004 |   enhanceDscWithOpenTelemetryRootSpanName(client);
323005 |   setupEventContextTrace(client);
323006 |   return client;
323007 | }
323008 | function validateOpenTelemetrySetup() {
         ^
SyntaxError: Cannot declare a function that shadows a let/const/class/function variable &#x27;_init&#x27;.
      at &lt;parse&gt; (/$bunfs/root/duo-linux-x64:323008:1)
      at native:11:43

Bun v1.3.10 (Linux x64)</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- balatro-mod-manager
- convertx
- gitlab-duo

  :white_check_mark: 11 packages built:

- atuin-desktop
- bun
- duplicati
- equibop
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
- surrealist
- windmill

---

Error logs: `aarch64-linux`

balatro-mod-manager
<pre>  Require stack:
  - /build/source/node_modules/rollup/dist/native.js
      at Module._resolveFilename (node:internal/modules/cjs/loader:1421:15)
      at defaultResolveImpl (node:internal/modules/cjs/loader:1059:19)
      at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1064:22)
      at Module._load (node:internal/modules/cjs/loader:1227:37)
      at TracingChannel.traceSync (node:diagnostics_channel:328:14)
      at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
      at Module.require (node:internal/modules/cjs/loader:1504:12)
      at require (node:internal/modules/helpers:152:16)
      at requireWithFriendlyError (/build/source/node_modules/rollup/dist/native.js:46:10)
      at Object.&lt;anonymous&gt; (/build/source/node_modules/rollup/dist/native.js:73:76) {
    code: &#x27;MODULE_NOT_FOUND&#x27;,
    requireStack: [ &#x27;/build/source/node_modules/rollup/dist/native.js&#x27; ]
  }
}

Node.js v24.13.0
error: script &quot;build&quot; exited with code 1
       Error beforeBuildCommand `bun run build` failed with exit code 1</pre>

gitlab-duo
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/lj1vv46b1jzhj5iqip427qmnjd1dpzxd-gitlab-duo-8.67.0
shrinking /nix/store/lj1vv46b1jzhj5iqip427qmnjd1dpzxd-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/lj1vv46b1jzhj5iqip427qmnjd1dpzxd-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/lj1vv46b1jzhj5iqip427qmnjd1dpzxd-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/lj1vv46b1jzhj5iqip427qmnjd1dpzxd-gitlab-duo-8.67.0/bin/duo --version
323003 |   }
323004 |   enhanceDscWithOpenTelemetryRootSpanName(client);
323005 |   setupEventContextTrace(client);
323006 |   return client;
323007 | }
323008 | function validateOpenTelemetrySetup() {
         ^
SyntaxError: Cannot declare a function that shadows a let/const/class/function variable &#x27;_init&#x27;.
      at &lt;parse&gt; (/$bunfs/root/duo-linux-arm64:323008:1)
      at native:11:43

Bun v1.3.10 (Linux arm64)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- atuin-desktop
- duplicati
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- atuin-desktop
- bun
- duplicati
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
