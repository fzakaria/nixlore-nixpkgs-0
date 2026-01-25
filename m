From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: WIndow doesn't open on KDE Wayland
Date: Sun, 25 Jan 2026 07:06:58 +0000
Message-ID: <483567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483567
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The app window doesn't open on KDE 6 running wayland, apparently due to wayland shenanigans.

Running it with `github-desktop --ozone-platform=x11` fixes the issue for me.

### Steps to reproduce

[Non-minimalistic config](https://github.com/chrisheib/nixconfig/)

- Add github-desktop to Packages
- Use KDE-Wayland
- Start the app from the launcher
- App icon appears, but window doesn't open

### Expected behaviour

App window correctly opens

### Screenshots

_No response_

### Relevant log output

```console
[340475:0125/075319.400233:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[340475:0125/075319.400278:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[340475:0125/075319.400292:ERROR:shared_image_factory.cc(946)] CreateSharedImage: could not create backing.
[340475:0125/075319.400725:ERROR:shared_image_manager.cc(224)] SharedImageManager::ProduceSkia: Trying to Produce a Skia representation from a non-existent mailbox.
[340475:0125/075319.400764:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[340428:0125/075319.411936:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`
```

### Notify maintainers

Package is marked as unmaintained, but @drupol @34j worked on this package last, so I'm pinging them.

Sorry wolfgang, didnt see the 'treewide' in time.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483567
