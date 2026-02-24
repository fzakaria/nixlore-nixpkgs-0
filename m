From: "Asqiir" <Asqiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: merkuro-calendar: Couldn't load pipewire
Date: Tue, 24 Feb 2026 22:12:51 +0000
Message-ID: <493810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493810
X-GitHub-Login: Asqiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I run 

`merkuro-calendar --version`

I get
 
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
merkuro.calendar 25.12.1
QThreadStorage: entry 2 destroyed before end of thread 0x55cc45d3c0f0
QThreadStorage: entry 1 destroyed before end of thread 0x55cc45d3c0f0
```


Possibly related to #432137.


### Steps to reproduce

Install `merkuro-calendar`. (In my case, with standalone home-manager and flakes.)

Run `merkuro-calendar --version`.

### Expected behaviour

Output: `merkuro.calendar 25.12.1`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I am on wayland and plasma6.

### System metadata

```
these 6 paths will be fetched (0.77 MiB download, 10.26 MiB unpacked):
  /nix/store/nyy0bvgjwd98x7ih8pl6pr79qjljgsf7-file-5.45
  /nix/store/bjgsr6vjn2zvp6xp28zf73ny8fnyy74b-gnu-config-2024-01-01
  /nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1
  /nix/store/c2p7haf4zzkbrir9zs662r68c5dmylbq-patchelf-0.15.2
  /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux
  /nix/store/y03z7y8cgdck7vk8qpim30vps4d22gzv-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/c2p7haf4zzkbrir9zs662r68c5dmylbq-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nyy0bvgjwd98x7ih8pl6pr79qjljgsf7-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bjgsr6vjn2zvp6xp28zf73ny8fnyy74b-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/y03z7y8cgdck7vk8qpim30vps4d22gzv-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/me/.config/nix/nix.conf:/nix/store/rmrqljy3va1j69swrj0704kqxag8visa-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/33xakj0fspqi6r77cimxr5k2ipz31khv-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/c6sqjqyk2hmwcfyr2bd1ap32pdx63ccq-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/me/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/me/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/me/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jfjg3jxpa1gcf32nnljwm7fmirl16yj4-lix-2.93.3/share`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`
```

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493810
