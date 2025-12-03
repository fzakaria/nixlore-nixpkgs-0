From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: varia: fails to launch (ModuleNotFoundError: No module named 'flag'
Date: Wed, 03 Dec 2025 09:06:11 +0000
Message-ID: <467411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467411
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

varia does not launch in the latest nixos 25.11 because of an import error.

### Steps to reproduce

1. add varia (nixpkgs 25.11) to environment
2. run varia in shell

### Expected behaviour

varia gets launched

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

error recieved:
```
Traceback (most recent call last):
  File "/nix/store/y4irppkvyxbyc6jv46j930g69cchm9ch-varia-2025.10.14-1/bin/.varia-wrapped", line 60, in <module>
    from variamain import main
  File "/nix/store/y4irppkvyxbyc6jv46j930g69cchm9ch-varia-2025.10.14-1/share/varia/varia/variamain.py", line 20, in <module>
    from download.actionrow import on_download_clicked
  File "/nix/store/y4irppkvyxbyc6jv46j930g69cchm9ch-varia-2025.10.14-1/share/varia/varia/download/actionrow.py", line 7, in <module>
    from download.details import show_download_details_dialog
  File "/nix/store/y4irppkvyxbyc6jv46j930g69cchm9ch-varia-2025.10.14-1/share/varia/varia/download/details.py", line 4, in <module>
    import flag
ModuleNotFoundError: No module named 'flag'
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467411
