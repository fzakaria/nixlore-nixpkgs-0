From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freemind
Date: Sun, 01 Mar 2026 13:48:31 +0000
Message-ID: <495521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495521
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add ``freemind`` to ``systemPackages``.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323007529

### Relevant log output

```console
freemind> Running phase: buildPhase
freemind> Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=UTF8
freemind> Buildfile: /build/freemind/build.xml
freemind>
freemind> init:
freemind>      [echo] FreeMind Version = 1.0.1, build 6.
freemind>      [echo] Checking for duplicate Resource strings
freemind>
freemind> xmlbind.checkStatusOfGeneration:
freemind>
freemind> gen:
freemind>
freemind> build:
freemind>     [mkdir] Created dir: /build/bin/classes
freemind>
freemind> BUILD FAILED
freemind> /build/freemind/build.xml:157: Unable to find a javac compiler;
freemind> com.sun.tools.javac.Main is not on the classpath.
freemind> Perhaps JAVA_HOME does not point to the JDK.
freemind> It is currently set to "/nix/store/lakdsf2fqlp84ygjq1p5a00avi3kymp7-openjdk-8u472-b08-jre/lib/openjdk/jre"
freemind>
freemind> Total time: 0 seconds
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495521
