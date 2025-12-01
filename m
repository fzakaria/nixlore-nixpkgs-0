From: "Korvox" <Korvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gollum: local-time cli option removed
Date: Mon, 01 Dec 2025 03:41:52 +0000
Message-ID: <466724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466724
X-GitHub-Login: Korvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Gollum removed the CLI switch that `services.gollum.local-time` refers to in 2024:

https://github.com/gollum/gollum/commit/42b2c42d4652e04fc93a8829a44372f259d160e3

The functionality still exists but its in the rb config file now:

https://github.com/gollum/gollum/wiki/Sample-config.rb


### Steps to reproduce

Try to set the local-time flag

### Expected behaviour

local-time switch removed or refactored to write the config entry

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1jb3cr525sgcvfl9s4mq39097rmch1d6-lix-2.93.3/share`
 - nixpkgs: `/nix/store/vfis5qdflk6m21gd1b7j9d31shlns4wn-source`



### Notify maintainers

@erictapen 
@bbenno 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466724
