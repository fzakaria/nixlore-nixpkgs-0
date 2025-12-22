From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: missing icon in desktop environment
Date: Mon, 22 Dec 2025 12:24:43 +0000
Message-ID: <473275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473275
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have installed bottles in NixOS, but its icon doesn't show in GNOME.

### Steps to reproduce

1. Add `pkgs.bottles` to `environment.systemPackages`.
2. `sudo nixos-rebuild boot`
3. Reboot
4. Search for "bottles" in the desktop environment and observe missing icon.

### Expected behaviour

I expect desktop apps to have icons. (And I see that the package has one in its store path, as well as a desktop file that references said icon. But apparently one or more references are wrong.)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

NixOS 25.11 with GNOME.

### Notify maintainers

@psydvl @SCOTT-HAMILTON @Gliczy @XBagon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473275
