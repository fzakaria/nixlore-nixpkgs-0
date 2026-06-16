From: "johnnyarojas" <johnnyarojas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: scaling stuck at 125%
Date: Tue, 16 Jun 2026 04:03:27 +0000
Message-ID: <532181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532181
X-GitHub-Login: johnnyarojas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

GDM doesn't apply the scaling set by the user on GNOME settings, any change always leads to 125% scaling

### Steps to reproduce

Install NixOS with GNOME as DE through graphical ISO
Login and change the scaling through the settings app
Log Out/Reboot into GDM

### Expected behaviour

Normally it would be expected for GDM to follow the users scaling

### Screenshots

https://github.com/user-attachments/assets/e0c13b95-1315-42b4-89cd-09dbb61e6a11

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.1550.bd0ff2d3eac2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/25495f3ync6jjqi5yfsi1qwiq1fqjmgb-nixos-26.05.1550.bd0ff2d3eac2/nixos`

### Notify maintainers

@jtojnar
@bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532181
