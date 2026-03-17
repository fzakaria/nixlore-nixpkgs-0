From: "hackerncoder" <hackerncoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: pystache missing for zip conversion
Date: Tue, 17 Mar 2026 00:53:19 +0000
Message-ID: <500574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500574
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Calibre cannot convert into ZIP as the package is missing pystache

### Steps to reproduce

1. Open calibre
2. Select any book (or import one)
3. Click "Convert Books"
4. Select "ZIP" in "Output format"
5. Click "OK" to start the conversion
6. It fails with the below output

(alternatively run `ebook-convert [input] output.zip`)

### Expected behaviour

Calibre converts the book into ZIP format

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/ijvnpgv8c8ir07v18xq9qw8flrvnbkrd-calibre-8.14.0/bin/.ebook-convert-wrapped", line 21, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/ijvnpgv8c8ir07v18xq9qw8flrvnbkrd-calibre-8.14.0/lib/calibre/calibre/ebooks/conversion/cli.py", line 428, in main
    plumber.run()
    ~~~~~~~~~~~^^
  File "/nix/store/ijvnpgv8c8ir07v18xq9qw8flrvnbkrd-calibre-8.14.0/lib/calibre/calibre/ebooks/conversion/plumber.py", line 1267, in run
    self.output_plugin.convert(self.oeb, self.output, self.input_plugin,
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self.opts, self.log)
        ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ijvnpgv8c8ir07v18xq9qw8flrvnbkrd-calibre-8.14.0/lib/calibre/calibre/ebooks/conversion/plugins/html_output.py", line 88, in convert
    import pystache
ModuleNotFoundError: No module named 'pystache'
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/qriqxr9awgmc9jw554bli9h3xgcchs5x-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 25.11 (Xantusia), 25.11.20260315.9fe1300`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3`
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ed/.config/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/home/ed/.config/kdedefaults/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/ed/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ed/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ed/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ed/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ed/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j23vzyvnkfqqmabdp076ipfl3man7r3c-lix-2.93.3/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/qriqxr9awgmc9jw554bli9h3xgcchs5x-source`

### Notify maintainers

@pSub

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500574
