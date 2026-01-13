From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Tue, 13 Jan 2026 21:13:37 +0000
Message-ID: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I noticed that brunos collection runner dialog looks different on the nixpkgs version compared to the downloaded AppImage from github releases itself.

### Steps to reproduce

* Install bruno 3.0.2 using nixpkgs
* create or import a new collection with several requests in a single folder
* right click on a folder and select run
* the resulting dialog looks like:
https://github.com/user-attachments/assets/356ba8a3-6ada-4b05-87a4-8dea934d1388

* Download the [AppImage](https://github.com/usebruno/bruno/releases/download/v3.0.2/bruno_3.0.2_x86_64_linux.AppImage) from [brunos github releases](https://github.com/usebruno/bruno/releases)
* create or import a new collection with severeal requests in a single folder
* right click on a folder and select run
* the dialog looks like:

https://github.com/user-attachments/assets/b29ff540-21c9-4aa7-b5fd-7dfd41d37974

### Expected behaviour

I'm not sure if this is even a bug or difference in how the app is built. But I would have expected that the delay field is present as well in the nixpkgs build.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`

### Notify maintainers

@gepbird @kashw2 @lucasew @mattpolzin @redyf @water-sucks @starsep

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479819
