From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fractal
Date: Sun, 24 Aug 2025 22:05:14 +0000
Message-ID: <436588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436588
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix build github:nixos/nixpkgs/cd06dcae53ade8da264967f9e944a1d332b0beeb#fractal -L`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
fractal> Run-time dependency glib-2.0 found: YES 2.84.3
fractal> Run-time dependency gio-2.0 found: YES 2.84.3
fractal> Run-time dependency gtk4 found: YES 4.18.6
fractal> Run-time dependency libadwaita-1 found: YES 1.7.5
fractal> Run-time dependency gstreamer-1.0 found: YES 1.26.3
fractal> Run-time dependency gstreamer-app-1.0 found: YES 1.26.3
fractal> Run-time dependency gstreamer-base-1.0 found: YES 1.26.3
fractal> Run-time dependency gstreamer-pbutils-1.0 found: YES 1.26.3
fractal> Run-time dependency gstreamer-play-1.0 found: YES 1.26.3
fractal> Run-time dependency gstreamer-video-1.0 found: YES 1.26.3
fractal> Run-time dependency gtksourceview-5 found: YES 5.16.0
fractal> Did not find CMake 'cmake'
fractal> Found CMake: NO
fractal> Run-time dependency libwebp found: NO (tried pkgconfig)
fractal> meson.build:35:0: ERROR: Dependency "libwebp" not found, tried pkgconfig
fractal> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

Building from master, not any branch

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.42-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/3wd8d2j20a5ij99wv9c1jlsbpa5908f5-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/65i985r9vf6jvhcpncj8yvk43851ln08-lix-2.91.3/share`
 - nixpkgs: `/nix/store/ra1d5rmdjp6jwia761ww36jijwn5jpx0-source`

### Notify maintainers

@NixOS/gnome

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436588
