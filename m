From: "egorkonovalov" <egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: GLib-GIO-ERROR: crashes when importing a file
Date: Sat, 17 Jan 2026 15:19:49 +0000
Message-ID: <481053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481053
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Anki crashes when I click the "Import" button.

### Steps to reproduce

1. Open Anki normally
2. Click "File" -> "Import"

### Expected behaviour

A file manager opens up

### Screenshots

https://github.com/user-attachments/assets/dd39ff9b-19ed-4390-ba10-edc9cbf9932a

### Relevant log output
```console
Starting Anki 25.09.2...
Wayland support is disabled by default due to bugs:
https://github.com/ankitects/anki/issues/1767
You can force it on with an env var: ANKI_WAYLAND=1
2026-01-17 16:03:02,291:INFO:aqt.mediasrv: Serving on http://127.0.0.1:43077
Starting main loop...

(python:48119): GLib-GIO-ERROR **: 16:03:05.912: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```
### Additional context

_No response_

### System metadata
```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre928726.e4bae1bd10c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9yzh0hf9mq844amfsypl08d8ywysksv1-nixos/nixos`
```
### Notify maintainers

@euank
@JuneStepp
@oxij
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
GitHub: https://github.com/NixOS/nixpkgs/issues/481053
