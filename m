From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] penpot-desktop: 0.13.1 -> 0.18.1
Date: Tue, 30 Sep 2025 04:22:18 +0000
Message-ID: <447314.c3349908387@nixpkgs.nixlore.dev>
In-Reply-To: <447314@nixpkgs.nixlore.dev>
References: <447314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447314#issuecomment-3349908387
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447314`
Commit: [`e08a255f826d15d132cdf074a90a29cf991af461`](https://github.com/NixOS/nixpkgs/commit/e08a255f826d15d132cdf074a90a29cf991af461) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e08a255f826d15d132cdf074a90a29cf991af461..pull/447314/head))
Merge: [`18720ef78f2913da5b3eef1e0c6802b94f1fb70b`](https://github.com/NixOS/nixpkgs/commit/18720ef78f2913da5b3eef1e0c6802b94f1fb70b)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/18118441202

---
### `x86_64-linux`

  :x: 1 package failed to build:

- penpot-desktop

---

Error logs: `x86_64-linux`

penpot-desktop
<pre>node_modules/node-api-version/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
node_modules/temp/node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
node_modules/@npmcli/fs/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
node_modules/@npmcli/move-file/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vlb2mnmw8382vc8nvhf50clydrbf8s6d-nodejs-24.8.0/bin/node&quot;
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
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
ERROR: electron version mismatch</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- penpot-desktop

---

Error logs: `aarch64-linux`

penpot-desktop
<pre>node_modules/node-api-version/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
node_modules/temp/node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
node_modules/@npmcli/move-file/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
node_modules/@npmcli/fs/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvshknrnpjz7wwqyhpqazdgqc9frhr8r-nodejs-24.8.0/bin/node&quot;
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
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
ERROR: electron version mismatch</pre>
