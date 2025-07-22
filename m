From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt.lxqt-config:lxqt-config-monitor: org.kde.KScreen dbus service unknown
Date: Tue, 22 Jul 2025 23:34:25 +0000
Message-ID: <427595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427595
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

With the latest KDE upgrades, `lxqt-config-monitor` stopped working, unable to find the KScreen dbus and systemd services.

### Steps to reproduce

Run `lxqt-config-monitor` in a terminal under the LXQt desktop environment.

### Expected behaviour

The LXQt monitor settings window should appear, allowing to configure monitors.

### Screenshots

_No response_

### Relevant log output

```console
$ lxqt-config-monitor 
org.kde.kscreen: Failed to request backend: "org.freedesktop.DBus.Error.ServiceUnknown" : "The name org.kde.KScreen was not provided by any .service files"
Connecting to KScreen...
Error: Config is invalid, probably backend couldn't load
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.git.008fd487fef1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fdj8dzj61v63p3861kk3gsgcfdsiaghl-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427595
