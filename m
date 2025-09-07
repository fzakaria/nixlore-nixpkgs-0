From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: crash when login to bambu lab cloud
Date: Sun, 07 Sep 2025 14:22:15 +0000
Message-ID: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When login in the bambulab cloud, the app segfault and closes.
Login info is not stored.

### Steps to reproduce

1. start bambu-studio
2. click on login
3. enter credentials 
4. the app crashes

### Expected behaviour

app shall perform login

### Screenshots

_No response_

### Relevant log output

```console
(bambu-studio:13027): Gtk-CRITICAL **: 16:17:44.401: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
after dlopen, network_module is 0x37d24340
1. lo    : 127.0.0.1
2. wlan0 : [redacted]

** (bambu-studio:13027): CRITICAL **: 16:17:47.592: Cannot register URI scheme wxfs more than once

** (bambu-studio:13027): CRITICAL **: 16:17:47.592: Cannot register URI scheme memory more than once
free(): invalid pointer
zsh: abort (core dumped)  bambu-studio
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250903.c6a788f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/b0vlbbvnq40yca0r0dx39092inxzlp5i-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/440951
