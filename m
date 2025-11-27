From: "vjackson725" <vjackson725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: key stuck issue on window switch, known bug in v4.1.1
Date: Thu, 27 Nov 2025 11:49:46 +0000
Message-ID: <465570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465570
X-GitHub-Login: vjackson725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Hello,

I recently switched to Nixpkgs 25.11, and started experiencing the bug mentioned in the title. This bug is confirmed on the GNOME bug tracker (https://gitlab.gnome.org/GNOME/mutter/-/issues/4416). Their proposed solution is, for now, to roll back to mutter v4.1. I propose that nixpkgs does the same. (Though there looks to be a fix that has been merged in the last few days. I don't know when that will become an official mutter version though.)

The last pull request to change the mutter version was #458325.

### Steps to reproduce

See linked GNOME bug report.

### Expected behaviour

See linked GNOME bug report.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11beta5.a320ce8e6e2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/zb2m9jgzcqsncf940nhncflx2874rc2j-nixos-25.11/nixos`

### Notify maintainers

@bobby285271
@dasj19
@hedning
@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465570
