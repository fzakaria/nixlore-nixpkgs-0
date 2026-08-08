From: "minh-tg" <minh-tg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge-gui: Advanced Settings controls do not respond with Qt 6.11
Date: Sat, 08 Aug 2026 23:08:52 +0000
Message-ID: <550634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550634
X-GitHub-Login: minh-tg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

  I’m running NixOS 26.05 on x86_64 with GNOME on Wayland.

  I installed `protonmail-bridge-gui` 3.25.0 from `nixos-unstable`. In Proton Mail Bridge, the following buttons in Settings => Advanced Settings do nothing:

  - Default ports => Change
  - Connection mode => Change
  - Export TLS certificates

  Basically all buttons below "Collect usage diagnostics" are not working properly.

#### System information
  - NixOS: 26.05
  - Architecture: x86_64-linux
  - Desktop: GNOME
  - Session: Wayland
  - Proton Mail Bridge: 3.25.0
  - Qt: 6.11.1
  - Kernel: 6.18.42

  The NixOS system itself uses the stable channel and only Proton Mail Bridge comes from nixos-unstable.


  For comparison, I tested Proton’s official 3.25.0 Linux package in an FHS environment on the same system. The buttons work there. That package bundles Qt 6.8.2, so this could be related to the Qt version or the nixpkgs packaging.

  Maybe related history:

  - https://github.com/NixOS/nixpkgs/issues/350165
  - https://github.com/NixOS/nixpkgs/issues/456408
  - https://github.com/NixOS/nixpkgs/pull/456754


### Steps to reproduce

1. Install `protonmail-bridge-gui` 3.25.0 from `nixos-unstable`.
2. Start Proton Mail Bridge.
3. Open Settings => Advanced Settings.
4. Click one of the buttons listed above.

### Expected behaviour


The corresponding settings dialog or file chooser opens.

### Actual behavior

Nothing happens.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.42, NixOS, 26.05 (Yarara), 26.05.20260806.445d861`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-26.05, nixos-unstable"`
- nixpkgs: `/nix/store/3534kmswzarh1x778kw7n57vacwqa751-nixos-26.05/nixos`

### Notify maintainers

@daniel-fahey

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550634
