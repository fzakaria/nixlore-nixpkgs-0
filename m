From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroic: opens new instance instead of closing
Date: Fri, 08 Aug 2025 15:54:24 +0000
Message-ID: <432037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432037
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Heroic will start a new instance every time the executable is run instead of closing with the following message:

```
Heroic is already running, quitting this instance
```

`heroic-unwrapped` behaves as expected.


### Steps to reproduce

This will start 2 instances:
```shell
nix shell nixpkgs#heroic
heroic &
sleep 2
heroic &
```

This will start 1 instance:
```shell
nix shell nixpkgs#heroic-unwrapped
heroic &
sleep 2
heroic &
```

### Expected behaviour

Any subsequent run of  `heroic` should exit with the message `Heroic is already running, quitting this instance`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


fetching path input 'path:/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250806.c2ae88e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ny/.config/nix/nix.conf:/nix/store/bl7whs4zl7pb6hlsyzqidr9w389b8888-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/bl7whs4zl7pb6hlsyzqidr9w389b8888-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/home/ny/.config/kdedefaults/nix/nix.conf:/nix/store/3pl02bbn8hqfk867rzilyfb6i569knla-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/bl7whs4zl7pb6hlsyzqidr9w389b8888-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/bzb99vsk65vdnahdbbljari9clqn461z-baloo-6.16.0/etc/xdg/nix/nix.conf:/home/ny/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ny/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ny/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ny/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/77m0y0vy6hmvp7vndljl9005ynxhkvf9-lix-2.91.3/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Notify maintainers

@aidalgol 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432037
