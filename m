From: "xiaoyv404" <xiaoyv404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HMCL: Game unable to start
Date: Tue, 24 Feb 2026 17:54:00 +0000
Message-ID: <493735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493735
X-GitHub-Login: xiaoyv404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Wrong libglfw lib referee in JAVA_TOOL_OPTIONS cause game unable to start

### Steps to reproduce

start a game instance

### Expected behaviour

game instance can start

### Screenshots

_No response_

### Relevant log output

```console
Picked up JAVA_TOOL_OPTIONS: -Dorg.lwjgl.glfw.libname=/nix/store/4f7yaqalsqkqlw47my4238a45wdb94m6-glfw-minecraft-3.4/lib/libglfw.so
[01:49:48] [@.util.SelfDependencyPatcher.patch/INFO] Missing JavaFX dependencies, attempting to patch in missing classes
[01:49:48] [@.util.SelfDependencyPatcher.loadFromCache/INFO]  - Loading dependencies...
[01:49:48] [@.util.SelfDependencyPatcher.patch/INFO]  - Done!
[01:49:48] [@.Launcher.main/INFO] *** HMCL 3.12.0.328 ***
[01:49:48] [@.Launcher.main/INFO] Operating System: Mac OS X 26.4
[01:49:48] [@.Launcher.main/INFO] System Architecture: ARM64
[01:49:48] [@.Launcher.main/INFO] Native Encoding: UTF-8
[01:49:48] [@.Launcher.main/INFO] JNU Encoding: UTF-8
[01:49:48] [@.Launcher.main/INFO] Java Architecture: ARM64
[01:49:48] [@.Launcher.main/INFO] Java Version: 25, Azul Systems, Inc.
```

### Additional context

https://github.com/NixOS/nixpkgs/pull/488585/changes#diff-bb2c1e06ea398dccc041c66498e89392f2a18f28ada3335a1834ed16da424c97R189-R191

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/00k5v1i44s1dqjryvq6q414rnha8x6ld-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers
@luochen1990 
@Moraxyc 
@Prince213 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493735
