From: "pharra" <pharra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd: systemctl kexec: /usr/bin/kexec is not available: No such file or directory
Date: Mon, 09 Mar 2026 07:20:22 +0000
Message-ID: <498149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498149
X-GitHub-Login: pharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

systemctl kexec: /usr/bin/kexec is not available: No such file or directory

### Steps to reproduce

run systemctl kexec in terminal

### Expected behaviour

soft-rebootS

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-> % nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux
copying path '/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux' from 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260307.8fbd436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/6cpsp91rynlgdgb968fz78vs2sbbrl2y-source`

### Notify maintainers

@flokl @ElvishJerricco

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498149
