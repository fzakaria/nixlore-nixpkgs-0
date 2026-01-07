From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.22.5 -> 0.23.0
Date: Wed, 07 Jan 2026 13:46:49 +0000
Message-ID: <477740.c3718976153@nixpkgs.nixlore.dev>
In-Reply-To: <477740@nixpkgs.nixlore.dev>
References: <477740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477740#issuecomment-3718976153
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477740`
Commit: [`5416114a2ff816058e2b53e47c91506ff88cb6b6`](https://github.com/NixOS/nixpkgs/commit/5416114a2ff816058e2b53e47c91506ff88cb6b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5416114a2ff816058e2b53e47c91506ff88cb6b6..pull/477740/head))
Merge: [`be34e23338363cc3283061a8639d3a8fdeab3b0e`](https://github.com/NixOS/nixpkgs/commit/be34e23338363cc3283061a8639d3a8fdeab3b0e)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/20782940922

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gemini-cli

  :white_check_mark: 1 package built:

- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---

Error logs: `x86_64-linux`

gemini-cli
<pre>
157 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0
shrinking /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@lydell/node-pty-linux-x64/pty.node
shrinking /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/clipboardy/fallbacks/linux/xsel
shrinking /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/tree-sitter-bash/prebuilds/linux-arm64/tree-sitter-bash.node
shrinking /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/tree-sitter-bash/prebuilds/linux-x64/tree-sitter-bash.node
checking for references to /build/ in /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0...
patching script interpreter paths in /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0
/nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/bin/node&quot;
/nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/bin/node&quot;
/nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/src/mime_cli.ts: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/bin/node&quot;
/nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-a2a-server/node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/bin/node&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/ad8iwixby5q4ax6374dx05fssmmrck5w-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/dist/docs/CONTRIBUTING.md points to /build directory: /build/source/CONTRIBUTING.md
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gemini-cli

  :white_check_mark: 1 package built:

- vscode-extensions.Google.gemini-cli-vscode-ide-companion

---

Error logs: `aarch64-linux`

gemini-cli
<pre>
157 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0
shrinking /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@lydell/node-pty-linux-arm64/pty.node
shrinking /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/clipboardy/fallbacks/linux/xsel
shrinking /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/tree-sitter-bash/prebuilds/linux-arm64/tree-sitter-bash.node
shrinking /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/tree-sitter-bash/prebuilds/linux-x64/tree-sitter-bash.node
checking for references to /build/ in /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0...
patching script interpreter paths in /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0
/nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/i5qxc7v6zwfi2bdykm892wdpq8lj0h4v-nodejs-22.21.1/bin/node&quot;
/nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/i5qxc7v6zwfi2bdykm892wdpq8lj0h4v-nodejs-22.21.1/bin/node&quot;
/nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/src/mime_cli.ts: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/i5qxc7v6zwfi2bdykm892wdpq8lj0h4v-nodejs-22.21.1/bin/node&quot;
/nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-a2a-server/node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/i5qxc7v6zwfi2bdykm892wdpq8lj0h4v-nodejs-22.21.1/bin/node&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/hhc6qy4px2642f7jgv4azsg0df8a481a-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/dist/docs/CONTRIBUTING.md points to /build directory: /build/source/CONTRIBUTING.md
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- gemini-cli
- vscode-extensions.Google.gemini-cli-vscode-ide-companion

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
changed 2 packages, and audited 645 packages in 6s

157 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-7439-1521879865/ in /nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0
/nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/bin/node&quot;
/nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/bin/node&quot;
/nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/node_modules/mime/src/mime_cli.ts: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/bin/node&quot;
/nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-a2a-server/node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/bin/node&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/8iwd25fky16732fgsbd0x3ngxiq1fdaz-gemini-cli-0.23.0/share/gemini-cli/node_modules/@google/gemini-cli-core/dist/docs/CONTRIBUTING.md points to /nix/build/nix-7439-1521879865 directory: /nix/build/nix-7439-1521879865/source/CONTRIBUTING.md
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
