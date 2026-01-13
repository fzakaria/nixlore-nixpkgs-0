From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.*-oss: update script: ordering of maven artifacts is not stable
Date: Tue, 13 Jan 2026 16:46:40 +0000
Message-ID: <479742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479742
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The update script produces JSON files for the maven artifacts for idea-oss and pycharm-oss.
Unfortunately it seems that the ordering in this json file is arbitrary and changes every run, resulting in a lot of unnecessary changes.

### Steps to reproduce

- be in `pkgs/applications/editors/jetbrains`
- run `./updater/main.py idea-oss` or `./updater/main.py pycharm-oss`

### Expected behaviour

The ordering is stable, the dependencies are always ordered in some deterministic way and rerunning the script without any dependency changes produces the same output

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479742
