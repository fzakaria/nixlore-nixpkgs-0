From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calamares-nixos-extensions: remove pantheon desktop
Date: Mon, 12 Oct 2026 17:34:21 +0000
Message-ID: <573292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573292
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The Pantheon Desktop does not work (for me). It often crashes and i loose data. It is dangerous to recommend it to users.

The first step to protect users from it is to not recommend it to new users. It might work for existing users.

If i'm the only one with these issues (https://github.com/NixOS/nixpkgs/issues/556713, https://github.com/NixOS/nixpkgs/issues/573274, https://github.com/NixOS/nixpkgs/issues/556736), we can keep it. Please comment if you also experience crashes or not as a Pantheon users. But i might be the last user left who bothers to use this broken software.

It can also be tested if the issues are resolved in nixos unstable, but i don't expect that.

### Steps to reproduce

1. Use Pantheon

### Expected behaviour

New users should not be able to install a broken desktop.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It looks relatively easy. I could figure it out. But you can do it if you know how it's done.

https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py#L161-L169

### System metadata

.

### Notify maintainers

@NixOS/pantheon please decide if this should be done. I'm not really involved anymore.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573292
