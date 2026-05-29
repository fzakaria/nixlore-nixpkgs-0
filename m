From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: featherpad core dump on file open
Date: Fri, 29 May 2026 17:21:08 +0000
Message-ID: <525653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525653
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Running FeatherPad 1.6.3
then open file dialog expected but get

(featherpad:5716): GLib-GIO-ERROR **: 10:35:36.454: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Aborted                    (core dumped) featherpad

### Steps to reproduce

Run latest FeatherPad 1.6.3 try to open file.

### Expected behaviour

open file dialog to appear.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

GNOME Shell 50.1
~ > nix-version
nix-version: command not found
~ > nix --version
nix (Nix) 2.34.7
~ > nixos-version
26.05pre1004030.64c08a7ca051 (Yarara)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/525653
