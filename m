From: "lukeduck321" <lukeduck321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: crash on STL export
Date: Thu, 14 May 2026 15:35:07 +0000
Message-ID: <520125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520125
X-GitHub-Login: lukeduck321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

https://github.com/user-attachments/assets/ca87e0ce-00d0-456a-9005-f8c4a1639bab


whenever trying to export an STL the entire freccad app locks up and crashes

### Steps to reproduce

freecad is defined in my nixos config in environment.systempackages
im launching the app through the desktop icon
issue happens on both a intel i5 nvidia 1650 and a thinkpad e14 gen7

### Expected behaviour

it should export an STL and remain open

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.85, NixOS, 25.11 (Xantusia), 25.11.10470.0c88e1f2bdb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/ir5c6k27xzwxip8byx2hpy9bvv26ns1w-nixos-25.11.10470.0c88e1f2bdb9/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520125
