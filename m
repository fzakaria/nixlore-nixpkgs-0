From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.eamodio.gitlens
Date: Sat, 15 Nov 2025 23:32:28 +0000
Message-ID: <462082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462082
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build .#vscode-extensions.eamodio.gitlens

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
❯ nix build .#vscode-extensions.eamodio.gitlens
error: builder for '/nix/store/ri4f19rqyr8pfg3bav0ayc4ib46c5hq0-gitlens-17.7.1.zip.drv' failed with exit code 1;
       last 25 log lines:
       >       at Function._load (node:internal/modules/cjs/loader:1263:12)
       >       at TracingChannel.traceSync (node:diagnostics_channel:328:14)
       >       at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
       >       at Module.require (node:internal/modules/cjs/loader:1463:12)
       >       at require (node:internal/modules/helpers:147:16)
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/index.js:49:17)
       >
       >   ERROR in composer.js
       >   composer.js from Terser plugin
       >   Failed to load native binding
       >   Error: Failed to load native binding
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/binding.js:333:11)
       >       at Module._compile (node:internal/modules/cjs/loader:1706:14)
       >       at Object..js (node:internal/modules/cjs/loader:1839:10)
       >       at Module.load (node:internal/modules/cjs/loader:1441:32)
       >       at Function._load (node:internal/modules/cjs/loader:1263:12)
       >       at TracingChannel.traceSync (node:diagnostics_channel:328:14)
       >       at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
       >       at Module.require (node:internal/modules/cjs/loader:1463:12)
       >       at require (node:internal/modules/helpers:147:16)
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/index.js:49:17)
       >
       >   webviews compiled with 9 errors and 12 warnings in 56511 ms
       >  ELIFECYCLE  Command failed with exit code 1.
       > \ ERROR  npm failed with exit code 1
       For full logs, run 'nix log /nix/store/ri4f19rqyr8pfg3bav0ayc4ib46c5hq0-gitlens-17.7.1.zip.drv'.
error: 1 dependencies of derivation '/nix/store/bhkcww4hc52jcw6mqn20gh4sfc8qsf9n-vscode-extension-gitlens-17.7.1.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qiglrv3r1xyp1ml27mpxrqnxyyprfy7q-lix-2.93.3/share`
 - nixpkgs: `/nix/store/3qm1p232ir67immv7qp9m41zf9xrkpam-source`

### Notify maintainers

@ratsclub

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462082
