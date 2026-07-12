From: "UnlimitedCookies" <UnlimitedCookies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: Video calls only display a black image
Date: Sun, 12 Jul 2026 02:06:30 +0000
Message-ID: <540927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540927
X-GitHub-Login: UnlimitedCookies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The video call stays black. This may be an issue with some upstream library. I am able to hear the other participant.

### Steps to reproduce

Initiate a video call. The screen stays black.

### Expected behaviour

Actual image of the other participant instead of the a black picture. I have verified by calling to an android phone that the culprit is not the other participant's video feed.

### Screenshots

https://github.com/user-attachments/assets/8c2f5c24-294a-4e02-9e99-668b9d81dd63

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@NickCao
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
GitHub: https://github.com/NixOS/nixpkgs/issues/540927
