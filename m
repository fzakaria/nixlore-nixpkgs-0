From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.desktopManager.plasma6: cannot connect to Google account
Date: Wed, 04 Nov 2026 05:01:49 +0000
Message-ID: <582991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582991
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

No response when the "Google" entry in an _Add New Account_ wizard is pressed.

### Steps to reproduce

1. Add the Nixpkgs packages `kdePackage.kaccounts-integration`, `kdePackages.kaccounts-providers` and `kdePackage.kio-gdrive` to the NixOS option `environment.systemPackages`.
2. Open an _Add New Account_ wizard, either from Dolphin or from _System Settings_.
3. Press the "Google" entry.

### Expected behaviour

The wizard proceeds into Google account setup.

### Screenshots

https://github.com/user-attachments/assets/6866bbc8-2977-4fab-96e1-c3e55bfd24ea
https://github.com/user-attachments/assets/a64e196e-2ebd-4ff5-bd7c-6105a290a7ac

### Relevant log output
```console
# If the wizard is opened from _System Settings_, it logs
QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name is not activatable")
# when the entry is pressed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261102.7dcdd87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/pa301fp7kqq70sk5cv2ghyibmnyw43sr-source`

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582991
