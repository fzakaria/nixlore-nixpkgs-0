From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-langservers-extracted: Fails to launch
Date: Sat, 13 Jun 2026 13:18:42 +0000
Message-ID: <531366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531366
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

vscode-langservers-extracted language servers fail to launch and dump out a huge log (I assume it is the entire js file).

### Steps to reproduce

1. Download vscode-langservers-extracted
2. Run ``vscode-html-language-server`` (or ``vscode-json-language-server`` or ``vscode-css-language-server``, all of them have the same bug.)
3. A huge error log will be dumped, with this error at the end
```
ReferenceError: require is not defined in ES module scope, you can use import instead
    at file:///nix/store/9vmj89aw8q9g4xb58gng7h27ybzq8hgm-vscode-langservers-extracted-4.10.0/lib/node_modules/vscode-langservers-extracted/lib/css-language-server/node/cssServerMain.js:1:14
    at ModuleJobSync.runSync (node:internal/modules/esm/module_job:541:37)
    at ModuleLoader.importSyncForRequire (node:internal/modules/esm/loader:366:47)
    at loadESMFromCJS (node:internal/modules/cjs/loader:1649:24)
    at Module._compile (node:internal/modules/cjs/loader:1812:5)
    at Object..js (node:internal/modules/cjs/loader:1961:10)
    at Module.load (node:internal/modules/cjs/loader:1553:32)
    at Module._load (node:internal/modules/cjs/loader:1355:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.require (node:internal/modules/cjs/loader:1576:12)

Node.js v24.15.0
```

### Expected behaviour

I expect it to run normally, usually I use it in nvim but this bug is unrelated to nvim i think, since it doesn't run standalone either.

### Screenshots

_No response_

### Relevant log output

```console
ReferenceError: require is not defined in ES module scope, you can use import instead
    at file:///nix/store/9vmj89aw8q9g4xb58gng7h27ybzq8hgm-vscode-langservers-extracted-4.10.0/lib/node_modules/vscode-langservers-extracted/lib/css-language-server/node/cssServerMain.js:1:14
    at ModuleJobSync.runSync (node:internal/modules/esm/module_job:541:37)
    at ModuleLoader.importSyncForRequire (node:internal/modules/esm/loader:366:47)
    at loadESMFromCJS (node:internal/modules/cjs/loader:1649:24)
    at Module._compile (node:internal/modules/cjs/loader:1812:5)
    at Object..js (node:internal/modules/cjs/loader:1961:10)
    at Module.load (node:internal/modules/cjs/loader:1553:32)
    at Module._load (node:internal/modules/cjs/loader:1355:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.require (node:internal/modules/cjs/loader:1576:12)

Node.js v24.15.0
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@Lord-Valen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531366
