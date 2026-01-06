From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: Backup plugin (built-in) uses non Nix version of 7za
Date: Tue, 06 Jan 2026 16:37:04 +0000
Message-ID: <477491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477491
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Joplin backup plugin (built-in) fails to "Create Backup"

### Steps to reproduce

1. Install Joplin Desktop
2. Start Joplin
3. Add a note
4. Select menu item "Tools | Create Backup"
5. Backup fails

### Expected behaviour

Backup Complete

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```
17:20:35❯ ~/.config/joplin-desktop/cache/7zip/7za 
Could not start dynamically linked executable: /home/user/.config/joplin-desktop/cache/7zip/7za
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### System metadata

```
18:00:49❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux
copying path '/nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.20251229.40ee5e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cmbq7d0mmapqfmfv0khszr37mihg2nnf-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/477491
