From: "philippswoboda" <philippswoboda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build failure: Electron
Date: Mon, 21 Sep 2026 10:14:18 +0000
Message-ID: <565484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565484
X-GitHub-Login: philippswoboda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Open pages from electron apps are displayed under a Wayland logo and not as the app itself (see screenshot)

### Steps to reproduce

it was after a new build with `sudo nixos-rebuild switch`

### Expected behaviour

That the open window is shown on the respective

### Screenshots

https://github.com/user-attachments/assets/385a5736-a8cd-4129-a068-8f764d94da3b

### Relevant log output
```console
PID: 2409 (electron)
           UID: 1000 (pswoboda)
           GID: 100 (users)
        Signal: 4 (ILL)
     Timestamp: Mon 2026-09-21 10:51:08 CEST (1h 12min ago)
  Command Line: /nix/store/02h3fcpwdwkypiap0kmmg4c6hsjrnc5c-electron-unwrapped-43.1.0/libexec/electron/electron
    Executable: /nix/store/02h3fcpwdwkypiap0kmmg4c6hsjrnc5c-electron-unwrapped-43.1.0/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-electron@autostart.service
          Unit: user@1000.service
     User Unit: app-electron@autostart.service
         Slice: user-1000.slice
     Owner UID: 1000 (pswoboda)
       Boot ID: 8b0dea46681b4a2f9628a58a363c0d8d
    Machine ID: 11093ef6ac544ff0908939976e848a74
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.electron.1000.8b0dea46681b4a2f9628a58a363c0d8d.2409.1789980668000000.zst (present)
  Size on Disk: 2.8M
       Message: Process 2409 (electron) of user 1000 dumped core.
                
                Module libdisplay-info.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Stack trace of thread 2409:
                #0  0x00005744ab0a0f04 n/a (electron + 0xa2caf04)
                #1  0x00005744a83299a6 n/a (electron + 0x75539a6)
                #2  0x00005744a4bb6de9 n/a (electron + 0x3de0de9)
                #3  0x00005744a4bb4500 n/a (electron + 0x3dde500)
                #4  0x00005744a429ec53 n/a (electron + 0x34c8c53)
                #5  0x000078d93fe2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #6  0x000078d93fe2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #7  0x00005744a3db0025 _start (electron + 0x2fda025)
                
                Stack trace of thread 2583:
                #0  0x000078d93fea6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                #1  0x000078d93fe9a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                #2  0x000078d93fe9a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                #3  0x000078d93ff17a0e __poll (libc.so.6 + 0x117a0e)
                #4  0x00005744a83290d7 n/a (electron + 0x75530d7)
                #5  0x00005744a9771679 n/a (electron + 0x899b679)
                #6  0x000078d93fe9dd93 start_thread (libc.so.6 + 0x9dd93)
                #7  0x000078d93ff258bc __clone3 (libc.so.6 + 0x1258bc)
                ELF object binary architecture: AMD x86-64
```
### Additional context

crash report:

           PID: 2409 (electron)
           UID: 1000 (pswoboda)
           GID: 100 (users)
        Signal: 4 (ILL)
     Timestamp: Mon 2026-09-21 10:51:08 CEST (1h 12min ago)
  Command Line: /nix/store/02h3fcpwdwkypiap0kmmg4c6hsjrnc5c-electron-unwrapped-43.1.0/libexec/electron/electron
    Executable: /nix/store/02h3fcpwdwkypiap0kmmg4c6hsjrnc5c-electron-unwrapped-43.1.0/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-electron@autostart.service
          Unit: user@1000.service
     User Unit: app-electron@autostart.service
         Slice: user-1000.slice
     Owner UID: 1000 (pswoboda)
       Boot ID: 8b0dea46681b4a2f9628a58a363c0d8d
    Machine ID: 11093ef6ac544ff0908939976e848a74
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.electron.1000.8b0dea46681b4a2f9628a58a363c0d8d.2409.1789980668000000.zst (present)
  Size on Disk: 2.8M
       Message: Process 2409 (electron) of user 1000 dumped core.

                Module libdisplay-info.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Stack trace of thread 2409:
                #0  0x00005744ab0a0f04 n/a (electron + 0xa2caf04)
                #1  0x00005744a83299a6 n/a (electron + 0x75539a6)
                #2  0x00005744a4bb6de9 n/a (electron + 0x3de0de9)
                #3  0x00005744a4bb4500 n/a (electron + 0x3dde500)
                #4  0x00005744a429ec53 n/a (electron + 0x34c8c53)
                #5  0x000078d93fe2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #6  0x000078d93fe2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #7  0x00005744a3db0025 _start (electron + 0x2fda025)

                Stack trace of thread 2583:
                #0  0x000078d93fea6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                #1  0x000078d93fe9a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                #2  0x000078d93fe9a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                #3  0x000078d93ff17a0e __poll (libc.so.6 + 0x117a0e)
                #4  0x00005744a83290d7 n/a (electron + 0x75530d7)
                #5  0x00005744a9771679 n/a (electron + 0x899b679)
                #6  0x000078d93fe9dd93 start_thread (libc.so.6 + 0x9dd93)
                #7  0x000078d93ff258bc __clone3 (libc.so.6 + 0x1258bc)
                ELF object binary architecture: AMD x86-64

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.05 (Yarara), 26.05.10304.6d663c0533ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/z8ia8s5lb7vbiix27yhwsr2ln84czli1-nixos-26.05/nixos`

### Notify maintainers

On previos version it worked then it showed the described behaviour, after an update I've got the bug again.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565484
