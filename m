From: "quiode" <quiode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell-extension-freon: Missing Dependencies
Date: Mon, 10 Aug 2026 15:34:17 +0000
Message-ID: <551177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551177
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Freon needs lm_sensors to read the sensors. Stated here: https://github.com/UshakovVasilii/gnome-shell-extension-freon/wiki

### Steps to reproduce

1. Install the extension
2. Extension can't read / display data

### Expected behaviour

Data is read / dependency is installed with extension

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/c3wx104i8sbhrgz5fkgg6myrx3mkkr64-source'
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/p095331qhbsbx5wl12ix6v5ripgsvajr-stdenv-linux
copying path '/nix/store/p095331qhbsbx5wl12ix6v5ripgsvajr-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260807.ee48b14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/quio/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/quio/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/quio/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/quio/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/mhjz95ssbjmg2miz08ydk8s865254ccr-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3rdl26142n3nrfark6z8zrih0aqlmggh-lix-2.94.2/share`
 - nixpkgs: `/nix/store/c3wx104i8sbhrgz5fkgg6myrx3mkkr64-source`


### Notify maintainers

@honnip 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551177
