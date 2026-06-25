From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.ispc`
Date: Thu, 25 Jun 2026 10:51:04 +0000
Message-ID: <535243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535243
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```bash
nix build nixpkgs#legacyPackages.i686-linux.ispc
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
In file included from builtins/builtins-c-cpu.cpp:42:
In file included from /nix/store/8b79ylscygvnq4sh92d80zipr4am7pic-glibc-2.42-61-dev/include/unistd.h:25:
In file included from /nix/store/8b79ylscygvnq4sh92d80zipr4am7pic-glibc-2.42-61-dev/include/features.h:548:
/nix/store/8b79ylscygvnq4sh92d80zipr4am7pic-glibc-2.42-61-dev/include/gnu/stubs.h:10:11: fatal error: 'gnu/stubs-64.h' file not found
   10 | # include <gnu/stubs-64.h>
      |           ^~~~~~~~~~~~~~~~
1 warning and 1 error generated.
```
### Additional context

[9fr6hwzv1pyhlbnbijb5948vaypc0ccj-ispc-1.30.0.drv](https://github.com/user-attachments/files/29333600/9fr6hwzv1pyhlbnbijb5948vaypc0ccj-ispc-1.30.0.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@thoughtpolice @athas @alexfmpe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535243
