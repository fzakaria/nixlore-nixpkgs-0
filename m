From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evcc: setting git commit breaks the link to release notes
Date: Sun, 19 Oct 2025 21:59:53 +0000
Message-ID: <453624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453624
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In `evcc` when you click on the version number in the bottom left it loads a non-existing link (https://github.com/evcc-io/evcc/commit/0.209.1 for my nixpkgs.)

This seems like it might be probably caused by us setting tag as a commit: https://github.com/NixOS/nixpkgs/blob/90a46a007f1e24fb04a78f3757240f63daacd95c/pkgs/by-name/ev/evcc/package.nix#L86 where upstream sets just the version: https://github.com/evcc-io/evcc/blob/master/.goreleaser.yml#L17

### Steps to reproduce

Press the link with version number on it at the bottom right of evcc page.

### Expected behaviour

Should load the releases page

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11, NixOS, 25.11 (Xantusia), 25.11.20251009.837076d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/2l4n4rya66p5pcj8q9vvbdrpx3qnfmag-source`

### Notify maintainers

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/453624
