From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {mariokart,starfox,zelda}64recomp: update past llvm 19
Date: Fri, 20 Nov 2026 19:58:40 +0000
Message-ID: <590981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590981
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`mariokart64recomp`, `starfox64recomp`, and `zelda64recomp` are currently pinned to llvm 19. we are about to drop llvm 18, and intend to drop llvm 19 in time for nixpkgs 27.05, come may. as these packages are unfree and require some `requireFile`d artifacts, we have no way whatsoever to test this package. come the time to drop llvm 19, these packages will likely be marked broken or dropped with prejudice if there's no way to test an upgrade to a newer llvm version. thus, we're opening this now to give much advance notice for the maintainers (or other users, or whoever else) to migrate these packages to a newer version, however that is possible.

### Steps to reproduce

https://github.com/NixOS/nixpkgs/blob/0620241eb2034447e9ff81c710ae987c2b5e6487/pkgs/by-name/ma/mariokart64recomp/package.nix#L43

https://github.com/NixOS/nixpkgs/blob/0620241eb2034447e9ff81c710ae987c2b5e6487/pkgs/by-name/st/starfox64recomp/package.nix#L52

https://github.com/NixOS/nixpkgs/blob/0620241eb2034447e9ff81c710ae987c2b5e6487/pkgs/by-name/ze/zelda64recomp/package.nix#L45

### Minimal reproducer

```nix
n/a
```

### Expected behaviour

depend on a newer llvm version.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

irrelevant

### Notify maintainers

@qubitnano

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590981
