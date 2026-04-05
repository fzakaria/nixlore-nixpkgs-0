From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.bluedevil: "Setup NAP Network" button in System Settings has no effect
Date: Sun, 05 Apr 2026 10:22:24 +0000
Message-ID: <506912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506912
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In System Settings > Bluetooth > [my phone], the "Setup NAP Network..." button has no effect.  Clicking it does nothing, not even raise an error message in any way that I could notice.

### Steps to reproduce

1. Pair a phone with your computer
2. Open it in KDE System Settings > Bluetooth > [my phone]
3. Press the "Setup NAP Network..." button

### Expected behaviour

Some dialogue opens, or some form is shown, or an error message appears either next to the button or in a popup dialogue.

### Screenshots

https://github.com/user-attachments/assets/8efeb5b8-79d5-41f4-8221-4d580e00d8ad

### Relevant log output
```console
`journalctl -f` and `journalctl --user -f` output nothing new when I press the button.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506912
