From: "BriellaBugs" <BriellaBugs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zapzap: Core dumps on startup
Date: Tue, 20 Oct 2026 19:50:52 +0000
Message-ID: <576523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576523
X-GitHub-Login: BriellaBugs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The application does not start, it crashes on startup

### Steps to reproduce

1. `$ nix-shell -p zapzap`
2. `$ zapzap`
3. `Aborted                    (core dumped) zapzap`


### Minimal reproducer

```nix

```

### Expected behaviour

The app opens normally

### Screenshots

_No response_

### Relevant log output

```console
$ zapzap
Dictionary migration did not copy de-DE-3-0.bdic: source is not a regular file
Dictionary migration did not copy en-GB-10-1.bdic: source is not a regular file
Dictionary migration did not copy en-US-10-1.bdic: source is not a regular file
Dictionary migration did not copy fr-FR-3-0.bdic: source is not a regular file
Dictionary migration did not copy sv-SE-3-0.bdic: source is not a regular file
The following paths were searched for Qt WebEngine Process:
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/libexec/QtWebEngineProcess
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/bin/QtWebEngineProcess
  /nix/store/j081gd66jjc9gps154nw4amdqpgzijar-zapzap-7.4.5/bin/QtWebEngineProcess
but could not find it.
You may override the default search path by using QTWEBENGINEPROCESS_PATH environment variable.

Aborted                    (core dumped) zapzap
```

### Additional context

[log.txt](https://github.com/user-attachments/files/33736968/log.txt)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.11 (Zokor), 26.11pre1095516.09063bd1f2b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/f79iqhh0yh5z6czs4qfsk9inrd0snh6l-nixos/nixos`

### Notify maintainers

@hatch01 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576523
