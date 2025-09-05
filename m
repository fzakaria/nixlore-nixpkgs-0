From: "calebegg" <calebegg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: Required dependency package-version-server not installed
Date: Fri, 05 Sep 2025 15:51:11 +0000
Message-ID: <440455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440455
X-GitHub-Login: calebegg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I installed zed-editor, but got errors with a default installed language server called "package-version-server" (it is used for showing versions of dependencies in npm's package.json). I filed https://github.com/zed-industries/package-version-server/issues/8 about this and the maintainer there said to install the nixos package for that language server, which solved my issue perfectly.

This language server package should probably be automatically installed when zed-editor is installed. I looked into submitting a PR for this but it seems actually really complicated to add an explicit package dependency, which is surprising to me. I look forward to seeing how to do this correctly.

### Steps to reproduce

1) Install zed-editor
2) Start Zed
3) (maybe required?) open a project with a package.json
4) Notice error messages in the status bar

### Expected behaviour

No errors in the status bar

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`



### Notify maintainers


@GaetanLepage @niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440455
