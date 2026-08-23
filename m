From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siril: relys on global Python executable
Date: Sun, 23 Aug 2026 14:44:05 +0000
Message-ID: <555759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555759
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When installing sirl without a global Python install it will fail to launch properly. The programme should be packaged such that it does not rely on a global Python install.

### Steps to reproduce

Remove any Python executables from your system (running `python` and `python3` in the terminal should fail) then install the Sirl package and launch it, note that it errors regarding a missing Python package. Now install `python3` and note the programme functioning as expected.

### Expected behaviour

No errors on launch

### Screenshots

_No response_

### Relevant log output

```console
ERROR: Python not found in system PATH.

Siril requires Python 3.9 or later.
Please install Python using your system package manager:

  Debian/Ubuntu:  sudo apt install python3 python3-venv python3-pip
  Fedora/RHEL:    sudo dnf install python3 python3-pip
  Arch Linux:     sudo pacman -S python python-pip
  openSUSE:       sudo zypper install python3 python3-pip
  macOS:          brew install python@3.9

After installing Python, restart Siril.

Failed to initialize Python virtual environment: Unknown error
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.20260820.5880666`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/yksqyaznir5maq7m4npq20ajrkf76jkb-source`

### Notify maintainers

@returntoreality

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555759
