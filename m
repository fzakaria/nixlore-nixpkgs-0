From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-rdbms: migrate to pyproject
Date: Fri, 05 Jun 2026 19:56:51 +0000
Message-ID: <528508.c4635018295@nixpkgs.nixlore.dev>
In-Reply-To: <528508@nixpkgs.nixlore.dev>
References: <528508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528508#issuecomment-4635018295
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528508`
Commit: [`8eef6e68f3cce03e8d30183f8db28cb485237724`](https://github.com/NixOS/nixpkgs/commit/8eef6e68f3cce03e8d30183f8db28cb485237724) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8eef6e68f3cce03e8d30183f8db28cb485237724..pull/528508/head))
Merge: [`e411c9f7af2ccbaec6ed83fcb4befac5e84280ca`](https://github.com/NixOS/nixpkgs/commit/e411c9f7af2ccbaec6ed83fcb4befac5e84280ca)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27029917439

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist

  :white_check_mark: 10 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-darwin`

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-13046-3210887623/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 224ms
(node:44388) Warning: File descriptor 19 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 10s 896ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ AggregateError: While persisting /nix/build/nix-13046-3210887623/source/web/.yarn/cache/@mui-icons-material-npm-7.3.9-69732af2b6-2df04e1f3e.zip/node_modules/@mui/icons-material/ -&gt; /nix/build/nix-13046-3210887623/source/web/node_modules/@mui/icons-material EBADF: bad file descriptor, write
    at node:fs:2293:20
    at FSReqCallback.oncomplete (node:fs:185:23)
➤ YN0000: └ Completed in 4s 802ms
➤ YN0000: · Failed with errors in 16s 330ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- prowler
- prowler.dist

  :white_check_mark: 10 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `aarch64-darwin`

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-7737-2621332290/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 180ms
(node:31088) Warning: File descriptor 18 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 11s 340ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ AggregateError: While persisting /nix/build/nix-7737-2621332290/source/web/.yarn/cache/@mui-icons-material-npm-7.3.9-69732af2b6-2df04e1f3e.zip/node_modules/@mui/icons-material/ -&gt; /nix/build/nix-7737-2621332290/source/web/node_modules/@mui/icons-material EBADF: bad file descriptor, write
    at node:fs:2293:20
    at FSReqCallback.oncomplete (node:fs:185:23)
➤ YN0000: └ Completed in 4s 581ms
➤ YN0000: · Failed with errors in 16s 885ms</pre>
