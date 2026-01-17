From: "onlyhavecans" <onlyhavecans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-dekstop: stable version non-functional with "This Version is Expired, please upgrade to use"
Date: Sat, 17 Jan 2026 16:11:08 +0000
Message-ID: <481074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481074
X-GitHub-Login: onlyhavecans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

This morning the signal-desktop app launches but returns an error that the version is expired and a new version needs to be installed. It does not receive or send any message.

### Steps to reproduce

Install the latest nixpkgs stable as of the time writing this ticket
```json
    "nixpkgs": {
      "locked": {
        "lastModified": 1768323494,
        "narHash": "sha256-yBXJLE6WCtrGo7LKiB6NOt6nisBEEkguC/lq/rP3zRQ=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-25.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
install `signal-desktop` and receive `signal-desktop --version`
```
NODE_ENV production
NODE_CONFIG_DIR /nix/store/92a8jic4ljyrxq46q99356m9f324isji-signal-desktop-7.83.0/share/signal-desktop/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME Amity
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/dos/.config/Signal
```
Launch signal in desktop

receive error

### Expected behaviour

the version should be up to date enough to send and recieve messages

### Screenshots

https://github.com/user-attachments/assets/f8119775-9546-4ae7-b1ce-85a0a07d528b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 25.11 (Xantusia), 25.11.20260113.2c3e5ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dos/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dos/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dos/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dos/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source`

### Notify maintainers

- @marcin-serwin
- @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481074
