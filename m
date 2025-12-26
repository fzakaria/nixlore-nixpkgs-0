From: "Ruahh" <Ruahh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siril: fails to launch on x86_64
Date: Fri, 26 Dec 2025 04:02:46 +0000
Message-ID: <474239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474239
X-GitHub-Login: Ruahh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Fails to launch with a critical GLib error.

### Steps to reproduce

Try to launch **Siril 1.4.0** under wayland. Same behavior whether installed systemwide or with home-manager.

### Expected behaviour

GUI opens without a critical error.

### Screenshots

_No response_

### Relevant log output

```console
Initializing FFTW multithreading support...
log: Welcome to siril v1.4.0
log: Supported file types: BMP images, PIC images (IRIS), PGM and PPM binary images, RAW images, FITS-CFA images, Films, SER sequences, TIFF images, XISF images, JPG images, JPEG XL images, PNG images, HEIF images, AVIF images.
log: Converting previous initfile: /home/user/.config/siril/config.ini
log: unknown settings variable core.gnuplot_dir
log: unknown settings variable debayer.top_down
log: unknown settings variable astrometry.asnet_sip_order
log: unknown settings variable astrometry.asnet_radius
log: unknown settings variable astrometry.asnet_max_seconds_run
log: unknown settings variable gui.warn_script_run
log: unknown settings variable gui_astrometry.cat_user
log: Setting CWD (Current Working Directory) to '/mnt/Storage/WorkingFolder'
log: Parallel processing enabled: using 16 logical processors.

(siril:3242): GLib-CRITICAL **: 03:54:12.083: g_spawn_sync: assertion 'argv[0] != NULL' failed
Error, signal 11:
Please report this bug to: https://gitlab.com/free-astro/siril/issues
log: Color management active.
log: JPEG ICC profiles supported.
siril(+0x154d7d) [0x55ffaa3d2d7d]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f42050419c0]
siril(+0x249066) [0x55ffaa4c7066]
/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0(+0x9989d) [0x7f420c49b89d]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7f420509a97a]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7f4205122d2c]
```

### Additional context

Tested on Plasma (via sddm) and Niri (via gdm). 
Have not tested under x11.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251225.3c1016e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/zqb72762xgvx9vq5a7sr9xjfl0w9zr25-source`

### Notify maintainers

@returntoreality 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474239
