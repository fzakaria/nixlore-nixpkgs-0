From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_24: Tests are failing on x86_64-darwin
Date: Tue, 23 Sep 2025 09:25:22 +0000
Message-ID: <445472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445472
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When building the package, the check phase fails due to failing tests.

### Steps to reproduce

Build `nodejs_24` on macOS x86-64

### Expected behaviour

Build and test successfully

### Screenshots

_No response_

### Relevant log output

```console
> Failed tests:
       > out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /nix/var/nix/builds/nix-build-nodejs-24.8.0.drv-80738-1651480278/node-v24.8.0/test/parallel/test-fs-cp-async-socket.mjs
       > out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /nix/var/nix/builds/nix-build-nodejs-24.8.0.drv-80738-1651480278/node-v24.8.0/test/parallel/test-fs-cp-sync-copy-socket-error.mjs
       > make: *** [Makefile:589: test-ci-js] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445472
