From: "christo-auer" <christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Fri, 08 Aug 2025 17:08:57 +0000
Message-ID: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when the LLM is trying to use the bash tool, it fails with

```bash
Error [ERR_DLOPEN_FAILED]: libstdc++.so.6: cannot open shared object file: No such
file or directory
```

### Steps to reproduce

- install/launch opencode
- tell LLM: `run ls using bash tool`
- observe error

### Expected behaviour

execution of bash tool is succesful

### Screenshots

_No response_

### Relevant log output

```console
Error [ERR_DLOPEN_FAILED]: libstdc++.so.6: cannot open shared object file: No such
file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250805.a683adc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/201v6s1hyhfb4m6flp3gqiva1yy23dvj-source`

### Notify maintainers

  @zestsystem @delafthi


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
GitHub: https://github.com/NixOS/nixpkgs/issues/432051
