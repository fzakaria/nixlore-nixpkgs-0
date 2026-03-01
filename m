From: "Chxrryo" <Chxrryo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatapk: Flatpaks starting very slow
Date: Sun, 01 Mar 2026 00:15:42 +0000
Message-ID: <495362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495362
X-GitHub-Login: Chxrryo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If I start flatpaks they need up to 1min to start.

### Steps to reproduce

Install flatpak as user and open it

### Expected behaviour

Fast startup

### Screenshots

_No response_

### Relevant log output
```console
flatpak run --verbose com.brave.Browser 
F: No installations directory in /etc/flatpak/installations.d. Skipping
F: Opening system flatpak installation at path /var/lib/flatpak
F: Opening user flatpak installation at path /home/lina/.local/share/flatpak
F: Opening user flatpak installation at path /home/lina/.local/share/flatpak
F: Skipping parental controls check for app/com.brave.Browser/x86_64/stable since parental controls are disabled globally
F: Opening user flatpak installation at path /home/lina/.local/share/flatpak
F: /home/lina/.local/share/flatpak/runtime/org.freedesktop.Platform/x86_64/25.08/6482ce412b0584ab2e2191db1c1de27b7072b8945c20e83a661d284b9c10e6d4/files/lib32 does not exist
F: Cleaning up unused container id 698161495
F: Allocated instance id 1562227208
F: Add defaults in dir /com/brave/Browser/
F: Add locks in dir /com/brave/Browser/
F: Not sharing "/home/lina/.config/kioslaverc" with sandbox: Unable to open path "/home/lina/.config/kioslaverc": No such file or directory
F: Not sharing "/run/.heim_org.h5l.kcm-socket" with sandbox: Unable to open path "/run/.heim_org.h5l.kcm-socket": No such file or directory
F: Allowing wayland access
F: Allowing pulseaudio access
F: Pulseaudio user configuration file '/home/lina/.config/pulse/client.conf': Fehler beim Öffnen der Datei »/home/lina/.config/pulse/client.conf«: No such file or directory
F: Pulseaudio user configuration file '/etc/pulse/client.conf': Fehler beim Öffnen der Datei »/etc/pulse/client.conf«: No such file or directory
F: CUPS configuration file '/home/lina/.cups/client.conf': Fehler beim Öffnen der Datei »/home/lina/.cups/client.conf«: No such file or directory
F: Running '/nix/store/qn1pfnn2xgfwdr6avw1fnvwsabi83973-bubblewrap-0.11.0/bin/bwrap --args 42 -- /nix/store/njzrg148bj0v4m055c9hzxkqqchiv833-xdg-dbus-proxy-0.1.6/bin/xdg-dbus-proxy --args=41' # <--- HERE it hangs a long time
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495362
