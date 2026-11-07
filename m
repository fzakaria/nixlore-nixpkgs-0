From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cantata: icons are cropped
Date: Sat, 07 Nov 2026 11:15:49 +0000
Message-ID: <584387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584387
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

All the icons are cropped in the application.

### Steps to reproduce

1. Open app.

### Expected behaviour

Fonts are perfectly aligned.

### Screenshots

**Preferences** window has quiet a bit of icons to show that:
https://github.com/user-attachments/assets/d8544032-b765-410a-ab32-1190768bf5c7

### Additional context

I ran the [flake from source](https://github.com/nullobsi/cantata/blob/main/flake.nix) repo and icons were correct there. That's because it bundles font awesome icons. I will make a PR with the fix.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.11 (Zokor), 26.11.20261017.09063bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`

### Notify maintainers

@peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584387
