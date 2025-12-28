From: "embeddedpenguin" <embeddedpenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-vpn: platforms say aarch64-darwin is supported but source shows only *-linux platforms are supported
Date: Sun, 28 Dec 2025 20:24:34 +0000
Message-ID: <474877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474877
X-GitHub-Login: embeddedpenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

This shows only x86_64-linux and aarch64-linux are supported: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/mu/mullvad-vpn/package.nix#L82

But search.nixos.org shows other platforms as supported: https://search.nixos.org/packages?channel=25.11&show=mullvad-vpn&query=mullvad-vpn

It's not a major issue or anything, but I wanted to make sure it was at least documented. The links under the platforms section to unsupported platforms go to nonexistent locations. @Br1ght0ne @ymarkus 



### Steps to reproduce

N/A

### Expected behaviour

The supported platforms should only list supported platforms.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/474877
