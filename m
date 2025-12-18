From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.9.4 -> 3.10.4
Date: Thu, 18 Dec 2025 00:24:54 +0000
Message-ID: <462771.c3667691981@nixpkgs.nixlore.dev>
In-Reply-To: <462771@nixpkgs.nixlore.dev>
References: <462771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462771#issuecomment-3667691981
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462771 -p bitwarden-desktop`
Commit: [`f87acf0b9900b545988f32236316771885fa0782`](https://github.com/NixOS/nixpkgs/commit/f87acf0b9900b545988f32236316771885fa0782) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f87acf0b9900b545988f32236316771885fa0782..pull/462771/head))
Merge: [`7f1e434a1fea37dd31ee80f99b2d5a59ea613e5f`](https://github.com/NixOS/nixpkgs/commit/7f1e434a1fea37dd31ee80f99b2d5a59ea613e5f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20321272484

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bitwarden-desktop

---

Error logs: `x86_64-darwin`

bitwarden-desktop
<pre>node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/dmg-builder/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/detect-port/bin/detect-port.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/bin/nyc.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/jest/bin/jest.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot;
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 3 minutes 36 seconds
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
/nix/store/vhsdvfk1fhjwpqwgq0g6n6k82wcpblid-stdenv-darwin/setup: line 272: patchelf: command not found</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bitwarden-desktop

---

Error logs: `aarch64-darwin`

bitwarden-desktop
<pre>node_modules/detect-port/bin/detect-port.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/bin/nyc.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/nyc/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/jest/bin/jest.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot;
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 1 minutes 30 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
/nix/store/7q15fk07bhmb7n65hng3464limlipx88-stdenv-darwin/setup: line 272: patchelf: command not found</pre>
