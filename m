From: "KaceyXam" <KaceyXam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-poral-wlr: screenshare freezes on latest version
Date: Mon, 27 Jul 2026 05:38:16 +0000
Message-ID: <546183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546183
X-GitHub-Login: KaceyXam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using the latest version of `xdg-desktop-portal-wlr`, version `0.8.3`, screensharing like through discord freezes on the first frame. This is a known issue with the portal and on they even [warn against upgrading](https://github.com/emersion/xdg-desktop-portal-wlr/releases/tag/v0.8.3) until they fix the issue.

### Steps to reproduce

1. Update to latest version of `xdg-desktop-portal-wlr`
2. Attempt screensharing though discord or other similar application

### Expected behaviour

The screenshare doesn't freeze on the first frame.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Since this is a known issue with the latest version of xdg-desktop-portal-wlr, the version used in nixpkgs should be downgraded to 0.8.2 as is recommended by the developers on the 0.8.3 release page.

[https://github.com/emersion/xdg-desktop-portal-wlr/releases/tag/v0.8.3](https://github.com/emersion/xdg-desktop-portal-wlr/releases/tag/v0.8.3)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Notify maintainers

@minijackson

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546183
