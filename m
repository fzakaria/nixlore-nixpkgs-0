From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amp-cli: fails to build in versionCheckPhase
Date: Fri, 22 May 2026 22:42:12 +0000
Message-ID: <523180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523180
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

This package is not built by hydra, so everyone builds it locally. Here's what I get on aarch64-darwin:
```
       > Executing versionCheckPhase
       > Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/i7pgpv13p9dgz5m6y4rrdcsf9ma3p8x9-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
```

The strange thing is, when I run that manually, that version is in there.
```
λ /nix/store/i7pgpv13p9dgz5m6y4rrdcsf9ma3p8x9-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
0.0.1779094967-g3f6594 (released 2026-05-18T09:02:47.000Z, 4d ago)
```

### Steps to reproduce

Try to build the package from latest nixos-unstable.

### Expected behaviour

It builds.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is probably related to #521496.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`


### Notify maintainers

@keegancsmith (😬) @burmudar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523180
