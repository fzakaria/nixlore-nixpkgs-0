From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cockpit-zfs, fzf-zsh-plugin, jmc2obj, melos: add update script and update
Date: Tue, 17 Mar 2026 21:23:58 +0000
Message-ID: <499297.c4078088918@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297#issuecomment-4078088918
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499297 --pkgs=pkgsCross.aarch64-multiplatform`
Commit: `0a693a89163b39145782d15553ed018ccc34aa12`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.cockpit-zfs

  :white_check_mark: 4 packages built:

- pkgsCross.aarch64-multiplatform.fzf-zsh-plugin
- pkgsCross.aarch64-multiplatform.jmc2obj
- pkgsCross.aarch64-multiplatform.melos
- pkgsCross.aarch64-multiplatform.nixpkgs-manual

---

Error logs: `x86_64-linux`

pkgsCross.aarch64-multiplatform.cockpit-zfs
<pre>[@45drives/houston-common-lib]:
[@45drives/houston-common-lib]:   Require stack:
[@45drives/houston-common-lib]:   - /build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js
[@45drives/houston-common-lib]:       at require$$0.Module._resolveFilename (/build/source/.pnp.cjs:16021:13)
[@45drives/houston-common-lib]:       at defaultResolveImpl (node:internal/modules/cjs/loader:1059:19)
[@45drives/houston-common-lib]:       at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1064:22)
[@45drives/houston-common-lib]:       at Module.&lt;anonymous&gt; (node:internal/modules/cjs/loader:1227:37)
[@45drives/houston-common-lib]:       at require$$0.Module._load (/build/source/.pnp.cjs:15907:31)
[@45drives/houston-common-lib]:       at TracingChannel.traceSync (node:diagnostics_channel:328:14)
[@45drives/houston-common-lib]:       at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
[@45drives/houston-common-lib]:       at Module.require (node:internal/modules/cjs/loader:1504:12)
[@45drives/houston-common-lib]:       at require (node:internal/modules/helpers:152:16)
[@45drives/houston-common-lib]:       at requireWithFriendlyError (/build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js:46:10)
[@45drives/houston-common-lib]: }
[@45drives/houston-common-lib]:
[@45drives/houston-common-lib]: Node.js v24.13.0
[@45drives/houston-common-lib]: Process exited (exit code 1), completed in 0s 356ms
The command failed in workspace @45drives/houston-common-lib@workspace:houston-common/houston-common-lib with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can&#x27;t satisfy the dependency graph
Failed with errors in 0s 363ms</pre>
