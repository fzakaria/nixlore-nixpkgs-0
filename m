From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: astro-language-server: Error: Cannot find module 'typescript'
Date: Fri, 05 Jun 2026 22:37:23 +0000
Message-ID: <528614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528614
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The LSP doesn't work due to it missing typescript in its own context.

### Steps to reproduce

1. `nix-shell -p astro-language-server`
1. `astro-ls --stdio`
1. Throws error

### Expected behaviour

It should run and not crash

### Screenshots

_No response_

### Relevant log output
```console
node:internal/modules/cjs/loader:1479
  throw err;
  ^

Error: Cannot find module 'typescript'
Require stack:
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/utils.js
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/codeActions.js
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/index.js
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/languageServerPlugin.js
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/nodeServer.js
- /nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/bin/nodeServer.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1476:15)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1049:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1073:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1094:12)
    at Module._load (node:internal/modules/cjs/loader:1262:25)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.require (node:internal/modules/cjs/loader:1576:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.<anonymous> (/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/utils.js:9:12)
    at Module._compile (node:internal/modules/cjs/loader:1830:14) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/utils.js',
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/codeActions.js',
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/plugins/typescript/index.js',
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/languageServerPlugin.js',
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/dist/nodeServer.js',
    '/nix/store/0gb474rzivla430d3f1ggd1lfz8c7ldg-astro-language-server-2.16.7/lib/node_modules/astro-language-server/packages/language-tools/language-server/bin/nodeServer.js'
  ]
}

Node.js v24.15.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

- @miniharinn
- @god464

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528614
