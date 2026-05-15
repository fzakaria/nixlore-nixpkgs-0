From: "ttamttam" <ttamttam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: bun segfaults in wsl2
Date: Fri, 15 May 2026 10:06:46 +0000
Message-ID: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383
X-GitHub-Login: ttamttam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since commit  9939a35d13a2, opencode is seg-faulting on my computer.

### Steps to reproduce

opencode --version

### Expected behaviour

Output: 1.14.33

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Obtained after I locked nixpkgs-unstable to the last working version:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-wsl-25.11.tar.gz, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/fxi8lviscg8j27y7km48y7n6x34m8xqi-nixos-25.11/nixos`

$ sudo nix-channel --list
nixos https://channels.nixos.org/nixos-25.11
nixos-wsl https://github.com/nix-community/NixOS-WSL/archive/refs/heads/release-25.11.tar.gz
nixpkgs-unstable https://github.com/NixOS/nixpkgs/archive/1b31087ac11ac1d2634ed938dd4761a917288938.tar.gz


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
GitHub: https://github.com/NixOS/nixpkgs/issues/520383
