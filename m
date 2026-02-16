From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcircuit: fails to start TK window properly
Date: Mon, 16 Feb 2026 19:25:03 +0000
Message-ID: <491122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491122
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Running xcircuit leads to the following error message in the TK console: 
```
error in slave eval:
value(s) for the -zoom option must be positive
```

The xcircuit window appears to spawn, but is not responsive to hotkeys.  Trying to click any button results in a SIGSEGV:

```
fish: Job 1, 'xcircuit' terminated by signal SIGSEGV (Address boundary error)
```

### Steps to reproduce

```
nix run github:nixos/nixpkgs/nixos-25.11#xcircuit
```

### Expected behaviour

xcircuit starts the TK window which can be interacted with normally

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Disabled my custom `.xcircuitrc` (which just loads my libraries).  
Running on Gnome.  

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source`

### Notify maintainers

@john-shaffer 
@spacefrogg 
@thoughtpolice 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/491122
