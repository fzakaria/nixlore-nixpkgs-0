From: "CouldBeMathijs" <CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore: New Video Export in 4.7 does not work
Date: Tue, 09 Jun 2026 09:28:47 +0000
Message-ID: <529852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529852
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The ffmpeg field isn't filled in automatically, and selecting the executable (which I found using `whereis ffmpeg` didn't work. I know it's probably something to do with needing to include it in the wrapper, but I'm not familiar enough with Nix to come up with something myself yet.

### Steps to reproduce

On a Score:
- File -> Export
Format: mp4
Locate existing installation, see how no ffmpeg binary is even selectable

### Expected behaviour

Ffmpeg is found at program start-up OR Ffmpeg is easily includable  

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mathijs/.config/nix/nix.conf:/nix/store/8gjxxpi10hgly6g2rssk4752mb100xiq-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/qiq8caxqaq7l861ra0rzm9xhgxwmnc0m-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/5fdwm8q8mkrjq14a2qfqkzfd58vgs5fq-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/mathijs/.config/kdedefaults/nix/nix.conf:/home/mathijs/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mathijs/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mathijs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mathijs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h0z6l2dpazrqiai1mnycrrvbafjqmpdm-lix-2.94.2/share`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`



### Notify maintainers

@vandenoever @doronbehar @sarunint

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529852
