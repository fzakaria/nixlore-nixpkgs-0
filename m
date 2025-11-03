From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: cant add drive
Date: Mon, 03 Nov 2025 12:07:52 +0000
Message-ID: <458086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458086
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I want to add a new drive I get the following errors, and no dialog is opening

### Steps to reproduce

1) install steam with `programs.steam.enable`
2) try to add a new drive

### Expected behaviour

A dialog should open to add a new drive

### Screenshots

_No response_

### Relevant log output

```console
Couldn't write /nix/.steam_exec_test.sh: Read-only file system
Couldn't write /nix/store/.steam_exec_test.sh: Read-only file system
Couldn't write /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/etc/rpc/.steam_exec_test.sh: Not a directory
Couldn't write /nix/store/zlp8zk1897l9mkd6s6sm8d1iil9qsv24-glibc-2.40-66/etc/rpc/.steam_exec_test.sh: Not a directory
Couldn't write /nix-support/.steam_exec_test.sh: Read-only file system
Couldn't write /usr/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/avahi/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/bash_completion.d/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/bluetooth/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/dbus-1/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/gtk-3.0/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/libnl/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/locale/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/man/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/nftables/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/nginx/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/OpenCL/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/pam.d/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/pkcs11/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/pkgconfig/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/ppp/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/profile.d/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/security/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/systemd/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/tpm2-tss/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/udev/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/wildmidi/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/X11/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/xdg/.steam_exec_test.sh: Read-only file system
Couldn't write /etc/xkeyboard-config-2/.steam_exec_test.sh: Read-only file system
Couldn't write /.host-etc/.steam_exec_test.sh: Read-only file system
Couldn't write /boot/.steam_exec_test.sh: Permission denied
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`



### Notify maintainers


@jagajaga @Atemu @K900 @mkg20001 @Atemu @K900 @mkg20001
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
GitHub: https://github.com/NixOS/nixpkgs/issues/458086
