From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drawio: The SUID sandbox helper binary was found ...
Date: Wed, 13 May 2026 08:26:34 +0000
Message-ID: <519693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519693
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Fails to install


### Steps to reproduce

```
$ NIXPKGS_ALLOW_UNFREE=1 nix profile add nixpkgs#drawio --impure
$ drawio
[442067:0513/101830.229611:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/pq5ya91w2jy60s4cxjwl1asky9wdwj2y-electron-41.3.0/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[1]    442067 trace trap (core dumped)  drawio
```

### Expected behaviour

drawio opens

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```
$ nix registry list | grep nixpkgs
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable
```


### System metadata

```
nix-shell -p nix-info --run "nix-info -m"                                                                                    133 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-22-generic, Ubuntu, 25.10 (Questing Quokka), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pwaprp7nfj1i05rnwm9djhzvm07kk476-nixpkgs/nixpkgs`
```


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/519693
