From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zrythm: does not build on 1.0.0
Date: Fri, 02 Oct 2026 14:44:30 +0000
Message-ID: <569473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569473
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Fails to build.

### Steps to reproduce

nix-shell -p zrythm

### Expected behaviour

builds correctly so it can be run.

### Screenshots

_No response_

### Relevant log output
```console
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/8gpg0b7sf0wx948favpgna4mj0bkyykw-zrythm-1.0.0/bin/zrythm_valgrind'
<stdin>: In function 'main':
<stdin>:68:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:
error: Cannot build '/nix/store/j294lsm0ynx36b9sk7hxl7amcd24kz1y-zrythm-1.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8gpg0b7sf0wx948favpgna4mj0bkyykw-zrythm-1.0.0
       Last 25 log lines:
       > - /nix/store/q9jbmybpirc9abqcqj4xmxbbbbvbjj48-gdk-pixbuf-2.44.8-dev/share
       > - /nix/store/ph4ib8mxy5yrw40k7a1l03bfd58hq6wj-zstd-1.5.7/share
       > - /nix/store/vkwq2iap75p0srizppc3jl2j5b1lxpln-xz-5.8.4/share
       > - /nix/store/hn8z4vzd5f0wawk155dvxyxmrn4dmi05-libwebp-1.6.0/share
       > - /nix/store/ki6hf4l2l5i6rp2m2vhkr492r627msl8-gdk-pixbuf-2.44.8/share
       > - /nix/store/4sybn1iicsp9ai87d9dqc5mlh520mz2n-graphene-1.10.8-dev/share
       > - /nix/store/48m7kz9i7dhc0c145a8r4aixcmq7a7k4-pango-1.57.1-dev/share
       > - /nix/store/7wszjs7s6cfvcby6p2qvbgipbjgmqbbp-harfbuzz-13.2.1-dev/share
       > - /nix/store/lplcjshr1g7qxz2zqdc4rwks9zvcaa9a-graphite2-1.3.15/share
       > - /nix/store/6k9mf97fcy9icj84s8pwy041yqw25wql-libxft-2.3.9/share
       > - /nix/store/znkfkqlm6n7b3ihhxf53qxajskkqfvy3-pango-1.57.1-bin/share
       > - /nix/store/r0qrx78hday3gr8dznxnniaf98c8lzjl-gsettings-desktop-schemas-50.1/share
       > - /nix/store/0bxxqghpd81agcp6ncz5d0rn3y4axk56-gtk4-4.22.4/share
       > - /nix/store/ihbvcq8mr5837dbflhgrzdm8q2s8wrs0-librsvg-2.62.3-dev/share
       > - /nix/store/ii7wr6b6b8c5fq1ci26rw7amkb4apwm8-librsvg-2.62.3/share
       > - /nix/store/qcwnw71iksl68k7fipizi6wn0s1xms9v-patchelf-0.15.2/share
       >
       > Running phase: gappsWrapperArgsHook
       > Running phase: dropIconThemeCache
       > Running phase: dropIconThemeCache
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > Wrapping program '/nix/store/8gpg0b7sf0wx948favpgna4mj0bkyykw-zrythm-1.0.0/bin/zrythm_valgrind'
       > <stdin>: In function 'main':
       > <stdin>:68:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:
       For full logs, run:
         nix log /nix/store/j294lsm0ynx36b9sk7hxl7amcd24kz1y-zrythm-1.0.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11pre1082427.b4fd65b198c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bwdkcsikdi5y8q2yjclgagzgg6k4i3di-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569473
