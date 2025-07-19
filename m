From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bash-language-server
Date: Sat, 19 Jul 2025 08:33:13 +0000
Message-ID: <426605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426605
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix run 'github:NixOS/nixpkgs/nixpkgs-unstable#bash-language-server'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303117055

### Relevant log output

```console
Running phase: buildPhase

> @ compile /build/source
> tsc -b server

Running phase: installPhase
Lockfile is up to date, resolution step is skipped
Already up to date

devDependencies:
- @types/jest 29.5.14
- @types/node 18.19.86
- @typescript-eslint/eslint-plugin 7.18.0
- @typescript-eslint/parser 7.18.0
- cross-spawn 7.0.6
- eslint 8.57.1
- eslint-config-prettier 9.1.0
- eslint-plugin-jest 28.11.0
- eslint-plugin-prettier 4.2.1
- eslint-plugin-simple-import-sort 12.1.1
- eslint-plugin-sort-class-members 1.21.0
- jest 29.7.0
- prettier 2.8.8
- ts-jest 29.3.2
- typescript 5.6.3
- vscode-languageserver 8.0.2
- vscode-languageserver-textdocument 1.0.12
rm: cannot remove 'node_modules/.pnpm-workspace-state.json': No such file or directory
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-cachyos, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/gx1xw4qcjikfgygmsfj0dm4iahmf6cxk-source`
```

### Notify maintainers

@doronbehar 
@gepbird 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426605
