From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_20
Date: Sun, 30 Nov 2025 16:09:01 +0000
Message-ID: <466605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466605
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. `nix build github:nixos/nixpkgs/71f1d68b32bdfba3cc93203521dd7cfb48df09ee#nodejs_20`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
not ok 905 parallel/test-fs-readdir-ucs2
  ---
  duration_ms: 23.16900
  severity: fail
  exitcode: 1
  stack: |-
    /build/node-v20.19.6/test/parallel/test-fs-readdir-ucs2.js:23
      throw e;
      ^

    Error: EILSEQ: illegal byte sequence, open '/build/node-v20.19.6/test/.tmp.925/=�^D�'
        at Object.openSync (node:fs:574:18)
        at Object.<anonymous> (/build/node-v20.19.6/test/parallel/test-fs-readdir-ucs2.js:19:19)
        at Module._compile (node:internal/modules/cjs/loader:1521:14)
        at Module._extensions..js (node:internal/modules/cjs/loader:1623:10)
        at Module.load (node:internal/modules/cjs/loader:1266:32)
        at Module._load (node:internal/modules/cjs/loader:1091:12)
        at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:164:12)
        at node:internal/main/run_main_module:28:49 {
      errno: -84,
      code: 'EILSEQ',
      syscall: 'open',
      path: '/build/node-v20.19.6/test/.tmp.925/=�\x04�'
    }

    Node.js v20.19.6
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251129.71f1d68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/vddckamnnrv95x5shy0lqsnmj6s0wi9h-source`

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466605
