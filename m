From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mindustry-server`: unable to execute mindustry, no such file or directory
Date: Sat, 30 Aug 2025 12:31:22 +0000
Message-ID: <438606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438606
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when running `mindustry-server` it exists with an error.

### Steps to reproduce

`nix run nixpkgs#mindustry-server --extra-experimental-features "nix-command flakes"`

### Expected behaviour

mindustry-server should run

### Screenshots

_No response_

### Relevant log output

```console
error: unable to execute '/nix/store/nzd8lqz7l4sw4ddprj3yh27s7bngg602-mindustry-146/bin/mindustry': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-23-generic, Ubuntu, 25.04 (Plucky Puffin), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xwqpbzrsaksqqvv5yq5ibhp08bl52v1i-nixpkgs/nixpkgs`

(also tried on nixos)

### Notify maintainers

@chkno @fgaz @TheKostins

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438606
