From: "bg228" <bg228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.yakuake: was unable to load the Konsole component.
Date: Sat, 06 Jun 2026 18:12:07 +0000
Message-ID: <528890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528890
X-GitHub-Login: bg228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Yakuake shows an error message stating "Yakuake was unable to load the Konsole component.
A Konsole installation is required to use Yakuake." instead of the terminal

### Steps to reproduce

Launch yakuake via krunner or in any other way

### Expected behaviour

It shows terminal window instead of an error

### Screenshots

https://github.com/user-attachments/assets/0ca7a552-b958-4aaa-a69e-7b4626b85897

### Relevant log output
```console
$ yakuake                                                                                                                                                                                                                                                                           
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
kf.coreaddons: "Could not load plugin from /nix/store/6ady7vf1i2a7pngfgd6hlq6ls3p8g4fv-konsole-26.04.1/lib/qt-6/plugins/kf6/parts/konsolepart.so: The plugin '/nix/store/6ady7vf1i2a7pngfgd6hlq6ls3p8g4fv-konsole-26.04.1/lib/qt-6/plugins/kf6/parts/konsolepart.so' uses incompatible Qt library. (6.11.0) [release]"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260603.6b31628`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(user): `"nixpkgs-unstable"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528890
