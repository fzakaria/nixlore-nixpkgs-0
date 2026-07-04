From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-login-manager: can't change background of login screen with 6.7.x
Date: Sat, 04 Jul 2026 21:36:42 +0000
Message-ID: <538498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538498
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to change the background via KDE's System Settings, upon clicking "Apply" I get a pop-up asking me to enter my password. I do. I receive no error, but the change does not get applied. Another user on [Nixos discorse](https://discourse.nixos.org/t/cant-change-login-screen-background-plasma-7-x/78748) sets it with `plasmalogin.conf`, and it does not work either since 6.7.x.

### Steps to reproduce

Try to change the login screen background in KDE's System Settings

### Expected behaviour

The background changes.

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
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538498
