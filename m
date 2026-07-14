From: "leander-hass" <leander-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whatsapp-for-mac: does not get update on aarch64-darwin
Date: Tue, 14 Jul 2026 15:12:21 +0000
Message-ID: <541836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541836
X-GitHub-Login: leander-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When launching WhatsApp for Mac, it says "Update WhatsApp" without you being able to use the app.

### Steps to reproduce

Install `whatsapp-for-mac` (maybe it does not work).
Ideally you already have it installed.

### Expected behaviour

As far as I can see, you just need to update the version number in the package configuration so the currently most recent version gets installed.
I hope that it is not much work for you to do and I will be very thankful to you if  we can get this issue resolved quickly!

### Screenshots

https://github.com/user-attachments/assets/87878b90-a7c6-4f4a-900b-864f92cc4906

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```txt
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/8jllsga98xcrncrn7y12ww7yn7fv78k0-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@iivusly

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541836
