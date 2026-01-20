From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: segmentation fault
Date: Tue, 20 Jan 2026 07:11:03 +0000
Message-ID: <481860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481860
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

when a svg icon is present on the system, flatpak cannot launch any apps -  segmentation fault 

### Steps to reproduce

1. from https://github.com/mio-19/nurpkgs/tree/957505caa36db2620d8b59b9a2d9932fffb82ef9 add `.#ccleste` to the system. reboot
2. sudo flatpak install com.spotify.Client    
3. flatpak run com.spotify.Client     
zsh: segmentation fault  flatpak run com.spotify.Client

### Expected behaviour

run

### Screenshots

_No response_

### Relevant log output

```console
F:     --ro-bind
F:     /bin
F:     /bin
F:     --ro-bind
F:     /gnu
F:     /gnu
F:     --bind
F:     /run
F:     /run
F:     --ro-bind
F:     /etc
F:     /etc
F:     --bind
F:     /run/user/1001/.dbus-proxy/
F:     /run/user/1001/.dbus-proxy/
F:     --perms
F:     0600
F:     --file
F:     41
F:     /.flatpak-info
F: bwrap --args 45 = ...
F:     --fd=44
F:     'unix:path=/run/user/1001/bus,guid=dacb4033ffa52cf684df28cd696e1fae'
F:     /run/user/1001/.dbus-proxy/session-bus-proxy-WULGJ3
F:     --filter
F:     '--own=com.spotify.Client.*'
F:     '--own=org.mpris.MediaPlayer2.com.spotify.Client.*'
F:     --talk=org.gnome.SessionManager
F:     --talk=org.kde.StatusNotifierWatcher
F:     --talk=org.gnome.SettingsDaemon.MediaKeys
F:     --own=org.mpris.MediaPlayer2.spotify
F:     '--call=org.freedesktop.portal.*=*'
F:     '--broadcast=org.freedesktop.portal.*=@/org/freedesktop/portal/*'
F: Running '/nix/store/csk28n2yj6pzwkslf3mn2gdxz33xxazr-bubblewrap-0.11.0/bin/bwrap --args 43 -- /nix/store/q7w64gc1gpaiv1bpzscbsssmqwsjc38n-xdg-dbus-proxy-0.1.6/bin/xdg-dbus-proxy --args=45'
zsh: segmentation fault  flatpak -vv run com.spotify.Client 2>&1 | 
zsh: done                tail -n 120
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6-cachyos, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/1vfr0x6az7qkpvlim4p12jsaqxrpmmik-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/xsar59hcn60nxlfdj14jsjskfskfmscp-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/q5npvajpn57nim28rbjiy3jp2g64dkps-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hz1f5nibclwljprc90zjb8rk42hjmh2z-lix-2.93.3/share`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`



### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481860
