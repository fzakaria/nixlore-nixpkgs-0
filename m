From: "irunonayran" <irunonayran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime: udev triggered backups not available
Date: Mon, 27 Apr 2026 18:05:52 +0000
Message-ID: <514122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514122
X-GitHub-Login: irunonayran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I want to start a backup when the USB drive is connected. This fails with the error:

`net.launchpad.backintime.InvalidCmd: Parameter 'cmd' contains non-whitelisted cmd/parameter (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils)
cmd=dbus.String('/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils -n19 /nix/store/g9h37kjrpvyzhsq4a79v2qkrpl4y1s7k-util-linux-2.42-bin/bin/ionice -c2 -n7 /nix/store/naiylrvy22d6xw4b29lqi7l04z617xsj-backintime-common-1.6.1/bin/backintime backup --background >/dev/null')
rest of parts=['/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/coreutils', '-n19', '/nix/store/g9h37kjrpvyzhsq4a79v2qkrpl4y1s7k-util-linux-2.42-bin/bin/ionice', '-c2', '-n7', '/nix/store/naiylrvy22d6xw4b29lqi7l04z617xsj-backintime-common-1.6.1/bin/backintime', 'backup', '--background', '>/dev/null']`

### Steps to reproduce

Create a backup profile and select "When drive gets connected (udev)" in  "Settings -> General -> Schedule"

### Expected behaviour

Backups triggered by device connection should be possible

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05pre985613.0726a0ecb6d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p6lqiyz07sm8qkxi2nwdfxwhb47i37ad-nixos/nixos`

### Notify maintainers


@stephen-huan 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/514122
