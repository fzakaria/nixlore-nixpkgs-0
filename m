From: "melonSorbet" <melonSorbet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.haishoku: attribute haishoku missing
Date: Mon, 29 Dec 2025 15:29:20 +0000
Message-ID: <475073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475073
X-GitHub-Login: melonSorbet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

i have tried to install haishoku with the specified command on nixos search
 ```
nix-shell -p python313Packages.haishoku
```
but it resulted in me getting
```
       error: attribute 'haishoku' missing
       at «string»:1:107:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (python313Packages.haishoku) ]; } ""
```
### Steps to reproduce

run
``` 
nix-shell -p python313Packages.haishoku
```
### Expected behaviour

attribute missin

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/5c59ziiwa0rw3j5cidgw1yvqqfdlzisg-nix-info
copying path '/nix/store/5c59ziiwa0rw3j5cidgw1yvqqfdlzisg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12-300.fc43.x86_64, Fedora Linux, 43 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hj8qvpyc7j9n0rpq6lg1asrk4s4kczpi-nixpkgs/nixpkgs`

### Notify maintainers

@Moraxyc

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475073
