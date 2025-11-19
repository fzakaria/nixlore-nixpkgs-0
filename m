From: "kittens-code" <kittens-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: valent
Date: Wed, 19 Nov 2025 13:47:21 +0000
Message-ID: <463193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463193
X-GitHub-Login: kittens-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Open terminal
- nh os switch (basically nixos-rebuild)
- Wait for build to finish
- Valent build doesn't finish
- Build ends with the error "Dependency "gobject-introspection-1.0" not found, tried pkgconfig" and returns a non-zero exit code

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313973577

### Relevant log output

```console
valent> Did not find CMake 'cmake'
valent> Found CMake: NO
valent> Run-time dependency sysprof-capture-4 found: NO (tried pkgconfig and cmake)
valent> Run-time dependency libwalbottle-0 found: NO (tried pkgconfig and cmake)
valent> Checking for function "clock_gettime" with dependency libportal-gtk4: YES 
valent> Checking for function "localtime_r" with dependency libportal-gtk4: YES 
valent> Checking for function "sched_getcpu" with dependency libportal-gtk4: YES 
valent> Checking for function "xdp_portal_create_remote_desktop_session_full" with dependency libportal-gtk4: YES 
valent> Compiler for C supports arguments -fvisibility=hidden: YES 
valent> Configuring config.h using configuration
valent> Configuring ca.andyholmes.Valent.metainfo.xml.in using configuration
valent> Program msgfmt found: YES (/nix/store/h9alj6a9rbxs0igfs5lmvsg2hb0vam24-gettext-0.25.1/bin/msgfmt)
valent> Program appstreamcli found: NO
valent> Configuring ca.andyholmes.Valent.desktop.in using configuration
valent> Configuring ca.andyholmes.Valent-autostart.desktop.in using configuration
valent> Program desktop-file-validate found: YES (/nix/store/84w99pwgn0bhl3qrnks97gl5lankpd1x-desktop-file-utils-0.28/bin/desktop-file-validate)
valent> Configuring ca.andyholmes.Valent.service using configuration
valent> Configuring valent-version.h using configuration
valent> Configuring valent-debug.h using configuration
valent> Build-time dependency glib-2.0 found: YES 2.86.1
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency gio-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
valent> Dependency gio-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency gio-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency glib-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
valent> Dependency gio-2.0 found: YES 2.86.1 (cached)
valent> Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
valent> Run-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig)
valent> 
valent> src/libvalent/meson.build:107:24: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/463193
