From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-control-center: OS build is not displayed
Date: Fri, 16 Jan 2026 21:29:06 +0000
Message-ID: <480818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480818
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In the “About” > “System Details” section, the “OS build” line (which is supposed to display the revision of nixpkgs currently installed as the base) does not display anything.

### Steps to reproduce

install nixos with nixos-25.11 branch (or pin this release as default branch) (2c3e5ec for example) and run gnome-control-center

### Expected behaviour

that it correctly displays the branch and version of nixpkgs corresponding to /etc/os-release

### Screenshots

https://github.com/user-attachments/assets/6e552770-37f5-4a09-969e-c2bd4518cd6f

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

$> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 25.11 (Xantusia), 25.11.20260113.2c3e5ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source`

### Notify maintainers

@bobby285271
@dasj19
@hedning
@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480818
