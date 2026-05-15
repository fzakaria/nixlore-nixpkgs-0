From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: save as does not work
Date: Fri, 15 May 2026 01:12:53 +0000
Message-ID: <520290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520290
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When i try to save a file using "save as", i get an error.

### Steps to reproduce

1. File -> Save As

### Expected behaviour

No errors.

### Screenshots

https://github.com/user-attachments/assets/5444ce4a-8842-4671-82bf-d34b6365716a

https://github.com/user-attachments/assets/abacd605-7383-4334-a057-a3b8db07c200

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/jlq8pxxrk3l8lav3smw23jpbajxqd9nv-inkscape-1.4.4/share/inkscape/extensions/gimp_xcf.py", line 201, in <module>
    GimpXcf().run()
    ~~~~~~~~~~~~~^^
  File "/nix/store/jlq8pxxrk3l8lav3smw23jpbajxqd9nv-inkscape-1.4.4/share/inkscape/extensions/inkex/base.py", line 255, in run
    self.save_raw(self.effect())
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/jlq8pxxrk3l8lav3smw23jpbajxqd9nv-inkscape-1.4.4/share/inkscape/extensions/inkex/base.py", line 301, in save_raw
    self.save(self.options.output)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jlq8pxxrk3l8lav3smw23jpbajxqd9nv-inkscape-1.4.4/share/inkscape/extensions/gimp_xcf.py", line 196, in save
    with open(xcf, "rb") as fhl:
         ~~~~^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/tmp/gimp-out-0qfwk5om/drawing.xcf.xcf'
```
### Additional context

File -> Save asks me for a file name and suggests SVG. Saving using that works. I don't know why Save As suggests XCF. Does that even support vector graphics?

When i choose a file same with SVG, save as also works. So i get an error with the default name. That should not happen.

Export as PNG or SVG also works.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"agenix, home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/fxi8lviscg8j27y7km48y7n6x34m8xqi-nixos-25.11/nixos`

### Notify maintainers

    @jtojnar @x123 @Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520290
