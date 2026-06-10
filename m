From: "NotLebedev" <NotLebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.jdk: Wrong popup positions with 25.0.2-b432.48
Date: Wed, 10 Jun 2026 13:29:33 +0000
Message-ID: <530364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530364
X-GitHub-Login: NotLebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After `jetbrains.jdk` was updated `25.0.2-b329.72` to `25.0.2-b432.48` popups started appearing at wrong positions if main window is on monitor to the right of origin (right monitor on two monitor setup).

### Steps to reproduce

1. Two monitors
2. KDE (not sure if this is relevant, have not tested on other desktops)
3. `idea`/`idea-oss` + `jetbrains.jdk` version `25.0.2-b432.48`
4. Open window and move it to the right monitor
5. Start typing in editor or otherwise cause a popup

### Expected behaviour

Popup should appear in the right place.

### Screenshots

Before:
https://github.com/user-attachments/assets/66d7070b-359c-424e-9487-04ba0c945a99
After:
https://github.com/user-attachments/assets/d01c795b-c073-4622-9053-529a6cb8886e

### Relevant log output
```console

```
### Additional context

100% an upstream issue.
I suspect this might be fixed in some of the newer releases.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530364
