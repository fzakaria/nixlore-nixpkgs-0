From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] COSMIC 1.12.0
Date: Mon, 30 Nov 2026 14:19:02 +0000
Message-ID: <594799.c7281181393@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799#issuecomment-7281181393
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594799`
Commit: `08c33a1055954fba4b63430c75d986dd03524b15`

---
### `x86_64-linux`

  ❌ 46 packages failed to build:

- android-mic
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-osk
- cosmic-panel
- cosmic-design-demo
- cosmic-player
- cosmic-reader
- cosmic-settings
- cosmic-applets
- cosmic-edit
- cosmic-term
- cosmic-viewer
- cosmic-workspaces-epoch
- enroll
- examine
- forecast
- libcosmicAppHook
- miro
- oboete
- onagre
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-mare-player
- quick-webapps
- pop-launcher
- cosmic-ext-applet-minimon
- cosmic-ext-applet-sysinfo
- tasks
- cosmic-store
- cosmic-ext-applet-external-monitor-brightness
- cosmic-app-library
- cosmic-bg
- cosmic-ext-applet-weather
- cosmic-comp
- xdg-desktop-portal-cosmic
- cosmic-ext-applet-privacy-indicator
- cosmic-settings-daemon

  ✅ 7 packages built:

- cosmic-icons
- cosmic-randr
- cosmic-screenshot
- cosmic-session
- cosmic-sound-theme
- cosmic-wallpapers
- open-scq30

---

Error logs: `x86_64-linux`

cosmic-settings
<pre>      - /nix/store/y628fn6y839ngbyzjh16xl1gcdkd7jr4-libxi-1.8.4-dev/lib/pkgconfig
      - /nix/store/p5l12dqzcwcr9a2nmjd9jwy0fp7wjh72-libxext-1.3.7-dev/lib/pkgconfig
      - /nix/store/fwfvspdxbqa2rp6l7m97qy161dk6a72q-libxau-1.0.12-dev/lib/pkgconfig
      - /nix/store/vwn8h1h54b33qcdk5pclkbvgkh2g886k-libxfixes-6.0.2-dev/lib/pkgconfig
      - /nix/store/kljinrxqwfpbqm3a5f5qhnkrcpkm3ik1-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/qgk8mvrqsn9f0fkv9c45v3ah0m2l9np7-wayland-1.26.0-dev/lib/pkgconfig
      - /nix/store/adj7pdmy1b0h48n0l6h6hs2mjb85rl50-vulkan-loader-1.4.363.0-dev/lib/pkgconfig
      - /nix/store/8x592s2r8x3d3vm9ibpznxhp8y3r5268-libinput-1.31.3-dev/lib/pkgconfig
      - /nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/lib/pkgconfig
      - /nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/share/pkgconfig
      - /nix/store/886j0603f712jikqrri2aanz8v74nqyr-pipewire-1.6.11-dev/lib/pkgconfig
      - /nix/store/1kkxbvph1zh39d9jsmgpqx547w3hanxv-pulseaudio-17.0-dev/lib/pkgconfig
      - /nix/store/39x6wy0kkf9l79h9y1pyjckhkpv8987v-libcap-2.78-dev/lib/pkgconfig
      - /nix/store/z4zi2sa446alc66wx7kh2apvmx9zp7cr-dav1d-1.5.3-dev/lib/pkgconfig
      - /nix/store/0gspkzbjd4izzkn3nc58zm41xyf187rl-pciutils-3.15.0/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

pop-launcher
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1986) panicked at /build/pop-launcher-1.12.0-vendor/source-registry-0/aws-lc-sys-0.47.0/builder/main.rs:751:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

cosmic-settings-daemon
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/zsbf8mpsw357nk486p72k38j0lqsznq8-openssl-3.5.9-dev: Failed to read /nix/store/zsbf8mpsw357nk486p72k38j0lqsznq8-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/zsbf8mpsw357nk486p72k38j0lqsznq8-openssl-3.5.9-dev: Failed to read /nix/store/zsbf8mpsw357nk486p72k38j0lqsznq8-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (3243) panicked at /build/cosmic-settings-daemon-1.12.0-vendor/source-registry-0/aws-lc-sys-0.47.0/builder/main.rs:751:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
