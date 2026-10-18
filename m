From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: godot_4_7
Date: Sun, 18 Oct 2026 03:06:36 +0000
Message-ID: <575473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575473
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `github:NixOS/nixpkgs/f0b687e10c0c5b2f199ca57127071ef922c0f92d#godot_4_7`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349441836

### Relevant log output

```console
scons build flags: -j16 alsa=true builtin_clipper2=true builtin_msdfgen=true builtin_rvo2_2d=true builtin_rvo2_3d=true builtin_xatlas=true ccflags=-fno-strict-aliasing dbus=true debug_symbols=true fontconfig=true linkflags=-Wl\,--build-id module_mono_enabled=false platform=linuxbsd precision=single production=true pulseaudio=true redirect_build_objects=false speechd=true target=editor touch=true udev=true use_sowrap=false wayland=true x11=true prefix=/nix/store/mf8xmm0p37pcyc04s1kxykw4d93vdw7z-godot-4.7.2-stable
scons: Reading SConscript files ...
Package harfbuzz-vector was not found in the pkg-config search path.
Perhaps you should add the directory containing `harfbuzz-vector.pc'
to the PKG_CONFIG_PATH environment variable
No package 'harfbuzz-vector' found
OSError: 'pkg-config harfbuzz harfbuzz-icu harfbuzz-raster harfbuzz-vector --cflags --libs' exited 1:
  File "/build/source/SConstruct", line 702:
    detect.configure(env)
  File "/build/source/platform/linuxbsd/detect.py", line 259:
    env.ParseConfig("pkg-config harfbuzz harfbuzz-icu harfbuzz-raster harfbuzz-vector --cflags --libs")
  File "/nix/store/hgnkdfcz2gqh21fnhlc12d6i6wqvm32z-scons-4.10.1/lib/python3.14/site-packages/SCons/Environment.py", line 1867:
    return function(self, self.backtick(command), unique)
  File "/nix/store/hgnkdfcz2gqh21fnhlc12d6i6wqvm32z-scons-4.10.1/lib/python3.14/site-packages/SCons/Environment.py", line 816:
    raise OSError(f'{command!r} exited {cp.returncode}')
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261015.8d71b6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/v1022icj0hhpj65rkps16p1y07cfv3qn-source`

### Notify maintainers

@corngood @shiryel @superherointj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575473
