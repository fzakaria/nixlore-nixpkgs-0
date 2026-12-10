From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insomnia: enormous download size when updating
Date: Thu, 10 Dec 2026 12:31:47 +0000
Message-ID: <600326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600326
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210123147.FFBmWHSCraxQJhQ_inboJ_nLRjsk-TzDDu3xoazA-a8@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When I update my system, Insomnia appears to download multiple times. Specifically:

* `Insomnia.Core-13.3.1.AppImage` (591MiB)
* `insomnia-13.3.1-extracted` (1.5 GiB)

It appears that the `-extracted` version is only used for grabbing the desktop icons, meaning it is downloading 1.5 GiB just to get a couple of images.

### Steps to reproduce

Update system when Insomnia needs an update.

### Minimal reproducer
```nix

```
### Expected behaviour

The download size is (at most) the normal size of the AppImage. For further improvements, another pre-built package could be used (for example the plain `.zip` which is just over half the size of the AppImage) or it could be built from source on Hydra.

### Screenshots

https://github.com/user-attachments/assets/e19c4007-b5b1-45ba-88b1-14bd0d6f9f50

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

@markus1189 @kashw2 @DataHearth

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600326
