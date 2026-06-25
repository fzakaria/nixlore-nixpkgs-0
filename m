From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonup-qt: GE-Proton11 needs protonup-qt 2.15.1
Date: Thu, 25 Jun 2026 22:00:43 +0000
Message-ID: <535405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535405
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

download and extracting of GE-Proton 11 download hangs infinitly. issue has been fixed upstream with 2.15.1

upstream issues:
`https://github.com/DavidoTek/ProtonUp-Qt/issues/627`
`https://github.com/DavidoTek/ProtonUp-Qt/issues/629`

current nixos-unstable and 26.05 are on protonup-qt 2.14.0 

### Steps to reproduce

start protonup-qt
download GE-Proton11-1

### Expected behaviour

extraction completes successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.2462.e8210c649915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
```

### Notify maintainers

@michaelBelsanti 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535405
