From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-talk-desktop: Audio device selection broken
Date: Fri, 13 Mar 2026 08:43:14 +0000
Message-ID: <499499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499499
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi,
I just tried out the talk desktop client and it worked fine, aside from one issue.
In the "Device test" window I cannot select another output device at all.
For the Audio Input device, it shows all devices, but if I select anything but the default one the test button bellow grays out.

I then tried out the package from the unstable branch via `nix run nixpkgs-unstable#nextcloud-talk-desktop`, but that didn't change the listed devices or behaviour when selecting one.

After that I downloaded the official flatpak and ran that and there the output and input audio device selection worked. Interestingly the listed audio input devices looked very different between the native and the flatpak version.

Does it work for anyone else?
Not sure, if this is a case of a missing dependency, a permission issue or something else entirely.

### Steps to reproduce

Install the nextcloud-talk-desktop, login, open the "Device test" window and check the audio device options.

### Expected behaviour

See the available audio devices listed for input and output. After selecting them, have them work and the test function available.

### Screenshots

The Flatpak version:
https://github.com/user-attachments/assets/74b1cac3-65b2-4cc4-83ce-438cdde235ab
https://github.com/user-attachments/assets/f7bbb1a8-ad11-4469-96d5-dc9ba75a88e9
https://github.com/user-attachments/assets/41715165-7232-4d34-ad07-56559c2ad158

The nixpkgs version:
https://github.com/user-attachments/assets/7c1e0454-2053-4f9f-8b96-f9e4e69753d2
The output device list is disabled here
https://github.com/user-attachments/assets/5cdade23-525b-4f4d-87ff-fd4c5270750e

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 25.11 (Xantusia), 25.11.20260311.0590cd3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.6`
 - nixpkgs: `/nix/store/ds2x1l37fidk2b65c4cwg77vp976fbd4-source`

### Notify maintainers

@kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499499
