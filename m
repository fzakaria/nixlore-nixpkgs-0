From: "Inarizxc" <Inarizxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty: Failed to create an EGL display
Date: Thu, 28 Aug 2025 11:41:26 +0000
Message-ID: <437888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437888
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to run ghostty on the integrated graphics card(amd), I get an error 
```
error(gtk_surface): surface failed to realize: Failed to create an EGL display
```

### Steps to reproduce

1. Try to run ghostty 
2. Get error

### Expected behaviour

Launching ghostty 

### Screenshots

_No response_

### Relevant log output

```console
info: ghostty version=1.1.3
info: ghostty build optimize=ReleaseFast
info: runtime=apprt.Runtime.gtk
info: font_backend=font.main.Backend.fontconfig_freetype
info: dependency harfbuzz=11.2.1
info: dependency fontconfig=21602
info: renderer=renderer.OpenGL
info: libxev backend=main.Backend.io_uring
info(os): setlocale from env result=ru_RU.UTF-8
info(gtk): GTK version build=4.18.6 runtime=4.18.6
info: reading configuration file path=/home/inari/.config/ghostty/config
info(config): default shell source=env value=/run/current-system/sw/bin/fish
warning(gtk): setting GDK_DEBUG=gl-no-fractional
warning(gtk): setting GDK_DISABLE=gles-api,vulkan
Unrecognized value "gl-no-fractional". Try GDK_DEBUG=help
info(gtk): libadwaita version build=1.7.4 runtime=1.7.4
error(gtk_surface): surface failed to realize: Failed to create an EGL display
warning(gtk_surface): this error is usually due to a driver or gtk bug
warning(gtk_surface): this is a common cause of this issue: https://gitlab.gnome.org/GNOME/gtk/-/issues/4950
fish: Job 1, 'ghostty' terminated by signal SIGSEGV (Address boundary error)
```

### Additional context

The same error causes WebGL to stop working in Firefox

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-zen1, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437888
