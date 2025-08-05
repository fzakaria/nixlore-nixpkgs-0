From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphical installer: fails on low-memory systems
Date: Tue, 05 Aug 2025 13:43:29 +0000
Message-ID: <431167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431167
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

See example https://discourse.nixos.org/t/install-freezes-at-46/22892

When running on a system with limited memory, the installer may seem to freeze, which is a bad experience.

### Steps to reproduce

Run the installer in a VM with 1 or 2 GB of memory

### Expected behaviour

a clear error message

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I can see a couple of possible improvements:

* Show an error/warning message on systems where memory is lower than 3GB
* Configure the OOM killer to be more agressive, so the installation will error instead of getting 'stuck'
* Configure some utility that shows a notification when memory gets low

### System metadata

n/a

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431167
