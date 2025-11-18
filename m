From: "jedesroches" <jedesroches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_pkl_0.29.1_=E2=86=92_0.30.0?=
Date: Tue, 18 Nov 2025 10:03:59 +0000
Message-ID: <462850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462850
X-GitHub-Login: jedesroches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

pkl

### Upstream version

0.30.0

### Nixpkgs version

unstable

### Changelog

https://pkl-lang.org/main/current/release-notes/0.30.html

### Additional context

I have tried to update the package myself and open a pull request, but updating the mitm dependencies fail with the following error:

```
1: Task failed with an exception.
-----------
* Where:
Initialization script '/nix/store/wdw15x3256w3gv7jkjmaz211q3344xvc-init-deps.gradle' line: 5

* What went wrong:
Execution failed for task ':pkl-config-java:nixDownloadDeps'.
> Could not resolve all files for configuration ':pkl-config-java:implementationDependenciesMetadata'.
   > Resolved 'org.msgpack:msgpack-core:0.9.8' which is not part of the dependency lock state
```

I am not familiar with gradle, and after looking around for a while, fixing the version of gradle to 0.9.1 for the new 0.30.0 build, trying to checkout the source and checking that the gradle lockfiles are up to date, I am at loss for how to fix this. I wouldn't mind opening a PR myself if someone could help me resolve this issue.

### Notify maintainers

@hugolgst 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462850
