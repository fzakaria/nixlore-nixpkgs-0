From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: 0.23.0 -> 0.25.2
Date: Mon, 26 Jan 2026 15:00:26 +0000
Message-ID: <484014.c3800035749@nixpkgs.nixlore.dev>
In-Reply-To: <484014@nixpkgs.nixlore.dev>
References: <484014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484014#issuecomment-3800035749
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484014`
Commit: [`4e08c4b544c5ce7d90353c1d72b4a60a7e5c8284`](https://github.com/NixOS/nixpkgs/commit/4e08c4b544c5ce7d90353c1d72b4a60a7e5c8284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e08c4b544c5ce7d90353c1d72b4a60a7e5c8284..pull/484014/head))
Merge: [`fdb44261dc8947697619ff75f8586b7fc1bca158`](https://github.com/NixOS/nixpkgs/commit/fdb44261dc8947697619ff75f8586b7fc1bca158)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/21361787792

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gemini-cli
- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gemini-cli
- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gemini-cli

  :white_check_mark: 1 package built:

- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---

Error logs: `x86_64-darwin`

gemini-cli
<pre>changed 2 packages, and audited 757 packages in 10s

184 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5678-2878964939/ in /nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2
/nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node&quot;
/nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node&quot;
/nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/src/mime_cli.ts: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node&quot;
/nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node&quot;
/nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-a2a-server/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node&quot;
making symlink relative: /nix/store/0660bv6w4gafbg3mpgxiw7yi74kcp3gl-gemini-cli-0.25.2/bin/gemini
fixupPhase completed in 1 minutes 55 seconds</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gemini-cli

  :white_check_mark: 1 package built:

- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---

Error logs: `aarch64-darwin`

gemini-cli
<pre>
184 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
installPhase completed in 40 seconds
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4730-2289780816/ in /nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2
/nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zphm4748w514z6p9g073f673sjl338gm-nodejs-22.22.0/bin/node&quot;
/nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zphm4748w514z6p9g073f673sjl338gm-nodejs-22.22.0/bin/node&quot;
/nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/src/mime_cli.ts: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zphm4748w514z6p9g073f673sjl338gm-nodejs-22.22.0/bin/node&quot;
/nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zphm4748w514z6p9g073f673sjl338gm-nodejs-22.22.0/bin/node&quot;
/nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/share/gemini-cli/node_modules/@google/gemini-cli-a2a-server/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zphm4748w514z6p9g073f673sjl338gm-nodejs-22.22.0/bin/node&quot;
making symlink relative: /nix/store/nlplir3fw1ifchb699ma20vla9y4zxb7-gemini-cli-0.25.2/bin/gemini
fixupPhase completed in 58 seconds</pre>
