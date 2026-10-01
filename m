From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Thu, 01 Oct 2026 15:52:49 +0000
Message-ID: <568905.c5935143261@nixpkgs.nixlore.dev>
In-Reply-To: <568905@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#issuecomment-5935143261
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568905`
Commit: `2412daa9af12be8b1fa2209b3a9cd64d83bd9fa5`

---
### `x86_64-linux`

  ✅ 1 package built:

- cline

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- cline

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- cline

---

cline
<pre>│ @cline/cline-hub build:webview:         }
│ @cline/cline-hub build:webview:       }
│ @cline/cline-hub build:webview:     }
│ @cline/cline-hub build:webview:   }
│ @cline/cline-hub build:webview: }
│ @cline/cline-hub build:webview:
│ @cline/cline-hub build:webview: Node.js v24.21.0
│ @cline/cline-hub build:webview: error: script &quot;build&quot; exited with code 1
│ @cline/cline-hub build:webview: Exited with code 1
│ ShellError: Failed with exit code 1
│  exitCode: 1,
│    stdout: &quot;@cline/cline-hub build:webview: $ tsc -b &amp;&amp; vite build\n@cline/cline-hub build:webview: file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:597\n@cline/cline-hub build:webview: \t\t\tconst error = /* @__PURE__ */ new Error(\&quot;Cannot find native binding. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.\&quot;);\n@cline/cline-hub build:webview: \t\t\t                              ^\n@cline/cline-hub build:webview: \n@cline/cline-hub build:webview: Error: Cannot find native binding. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.\n@cline/cline-hub build:webview:     at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:597:34\n@cline/cline-hub build:webview:     at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:9:49\n@cline/cline-hub build:webview:     ... 2 lines matching cause stack trace ...\n@cline/cline-hub build:webview:     at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:   cause: Error: Cannot find module &#x27;@rolldown/binding-wasm32-wasi&#x27;\n@cline/cline-hub build:webview:   Require stack:\n@cline/cline-hub build:webview:   - /nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs\n@cline/cline-hub build:webview:       at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:494:18\n@cline/cline-hub build:webview:       ... 6 lines matching cause stack trace ...\n@cline/cline-hub build:webview:       at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:     cause: Error: Cannot find module &#x27;./rolldown-binding.wasi.cjs&#x27;\n@cline/cline-hub build:webview:     Require stack:\n@cline/cline-hub build:webview:     - /nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs\n@cline/cline-hub build:webview:         at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:494:18\n@cline/cline-hub build:webview:         ... 6 lines matching cause stack trace ...\n@cline/cline-hub build:webview:         at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:       cause: Error: Cannot find module &#x27;@rolldown/binding-darwin-arm64&#x27;\n@cline/cline-hub build:webview:       Require stack:\n@cline/cline-hub build:webview:       - /nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs\n@cline/cline-hub build:webview:           at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:494:18\n@cline/cline-hub build:webview:           ... 6 lines matching cause stack trace ...\n@cline/cline-hub build:webview:           at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:         cause: Error: Cannot find module &#x27;./rolldown-binding.darwin-arm64.node&#x27;\n@cline/cline-hub build:webview:         Require stack:\n@cline/cline-hub build:webview:         - /nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs\n@cline/cline-hub build:webview:             at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:494:18\n@cline/cline-hub build:webview:             ... 6 lines matching cause stack trace ...\n@cline/cline-hub build:webview:             at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:           cause: Error: Cannot find module &#x27;@rolldown/binding-darwin-universal&#x27;\n@cline/cline-hub build:webview:           Require stack:\n@cline/cline-hub build:webview:           - /nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs\n@cline/cline-hub build:webview:               at file:///nix/var/nix/builds/nix-18629-1202956051/source/node_modules/.bun/rolldown@1.2.5/node_modules/rolldown/dist/shared/binding-C__LJDBG.mjs:494:18\n@cline/cline-hub build:webview:               ... 6 lines matching cause stack trace ...\n@cline/cline-hub build:webview:               at async node:internal/modules/esm/loader:647:26 {\n@cline/cline-hub build:webview:             cause: [Error]\n@cline/cline-hub build:webview:           }\n@cline/cline-hub build:webview:         }\n@cline/cline-hub build:webview:       }\n@cline/cline-hub build:webview:     }\n@cline/cline-hub build:webview:   }\n@cline/cline-hub build:webview: }\n@cline/cline-hub build:webview: \n@cline/cline-hub build:webview: Node.js v24.21.0\n@cline/cline-hub build:webview: error: script \&quot;build\&quot; exited with code 1\n@cline/cline-hub build:webview: Exited with code 1\n&quot;,
│    stderr: &quot;&quot;,
│
│       at ShellPromise (unknown:75:16)
│       at BunShell2 (unknown:191:36)
│
│ Bun v1.4.2 (macOS arm64)
└─ Exited with code 1
</pre>
