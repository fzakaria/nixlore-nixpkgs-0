From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gradle: does not respect JAVA_HOME
Date: Sat, 18 Oct 2025 18:54:14 +0000
Message-ID: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Gradle does not respect JAVA_HOME (thus its impossible to dynamically change JDK which gradle uses). There was similar issue before: #125819, was closed with #119444 but not actually resolved. For context, maven does respect.

### Steps to reproduce

Install any gradle. Run this:
```
export JAVA_HOME=111 # should break gradle, but doesnt, gradle just ignores this and uses default
gradle -v
```

### Expected behaviour

Respecting JAVA_HOME

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.20251016.98ff3f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/rfxbkh3034xxfcl337qp6an9fad7mxlq-source`

### Notify maintainers

@britter @liff @lorenzleutgeb @chayleaf @FliegendeWurst @Infinidoge @tomodachi94 @chayleaf @FliegendeWurst @Infinidoge @tomodachi94

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453296
