From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.skanpage: Segmentation fault on startup
Date: Tue, 02 Jun 2026 11:59:18 +0000
Message-ID: <527107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527107
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`skanpage` crashes on startup with a segmentation fault

### Steps to reproduce

1. Attempt to launch `skanpage` (I attempted to try it out because it was pulled in automatically in the new NixOS version)
2. Segmentation fault
3. But `skanpage --help` works

### Expected behaviour

No crash

### Screenshots

_No response_

### Relevant log output
```console
$ skanpage
KCrash: Application '.skanpage-wrapped' crashing... crashRecursionCounter = 2
Segmentation fault         (core dumped) skanpage

$ skanpage --help
Usage: skanpage [options]
Multi-page scanning application by KDE.

Options:
  -h, --help                   Displays help on commandline options.
  --help-all                   Displays help, including generic Qt options.
  -v, --version                Displays version information.
  --author                     Show author information.
  --license                    Show license information.
  --desktopfile <file name>    The base file name of the desktop entry for this
                               application.
  -d, --device <device>        Sane scanner device name. Use “test” for test
                               device.
  -o, --options <options.txt>  A file path in which the options of your scanner
                               device are dumped.
  -i, --import <image>         A local image or PDF file that shall be
                               imported. Image formats must be supported by Qt.
QThreadStorage: entry 2 destroyed before end of thread 0x60f9c6c09b40
QThreadStorage: entry 1 destroyed before end of thread 0x60f9c6c09b40
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527107
