From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 10:01:44 +0000
Message-ID: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The plasmashell is crashing during login after updating to plasma 6.6.1.

### Steps to reproduce

update flake to latest unstable

### Expected behaviour

Plasmashell should start just fine

### Screenshots

_No response_

### Relevant log output

```console
Mär 03 10:57:21 Yon systemd[3270]: Starting KDE Plasma Workspace...
Mär 03 10:57:21 Yon plasmashell[3818]: could not connect to display 
Mär 03 10:57:21 Yon plasmashell[3818]: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
Mär 03 10:57:21 Yon plasmashell[3818]: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Mär 03 10:57:21 Yon plasmashell[3818]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
                                        
                                        Available platform plugins are: linuxfb, minimalegl, xcb, vnc, vkkhrdisplay, minimal, wayland-brcm, wayland-egl, wayland, eglfs, offscreen.
Mär 03 10:57:21 Yon systemd-coredump[3837]: Process 3818 (.plasmashell-wr) of user 1000 dumped core.
                                             
                                             Module libICE.so.6 without build-id.
                                             Module libSM.so.6 without build-id.
                                             Module libX11-xcb.so.1 without build-id.
                                             Module libxcb-xkb.so.1 without build-id.
                                             Module libxcb-shape.so.0 without build-id.
                                             Module libxcb-render.so.0 without build-id.
                                             Module libxcb-xfixes.so.0 without build-id.
                                             Module libxcb-sync.so.1 without build-id.
                                             Module libxcb-shm.so.0 without build-id.
                                             Module libxcb-render-util.so.0 without build-id.
                                             Module libxcb-image.so.0 without build-id.
                                             Module libxcb-util.so.1 without build-id.
                                             Module libxcb-icccm.so.4 without build-id.
                                             Module libxcb-cursor.so.0 without build-id.
                                             Module libxkbcommon-x11.so.0 without build-id.
                                             Module libunistring.so.5 without build-id.
                                             Module libselinux.so.1 without build-id.
                                             Module libpsl.so.5 without build-id.
                                             Module libssh2.so.1 without build-id.
                                             Module libidn2.so.0 without build-id.
                                             Module libnghttp2.so.14 without build-id.
                                             Module libngtcp2.so.16 without build-id.
                                             Module libngtcp2_crypto_ossl.so.0 without build-id.
                                             Module libnghttp3.so.9 without build-id.
                                             Module libduktape.so.207 without build-id.
                                             Module libogg.so.0 without build-id.
                                             Module libvorbis.so.0 without build-id.
                                             Module libgraphite2.so.3 without build-id.
                                             Module libexpat.so.1 without build-id.
                                             Module libpcre2-8.so.0 without build-id.
                                             Module libpxbackend-1.0.so without build-id.
                                             Module libbrotlicommon.so.1 without build-id.
                                             Module libkeyutils.so.1 without build-id.
                                             Module libkrb5support.so.0 without build-id.
                                             Module libcom_err.so.3 without build-id.
                                             Module libk5crypto.so.3 without build-id.
                                             Module libkrb5.so.3 without build-id.
                                             Module libltdl.so.7 without build-id.
                                             Module libvorbisfile.so.3 without build-id.
                                             Module liblzma.so.5 without build-id.
                                             Module libbz2.so.1 without build-id.
                                             Module libimobiledevice-glue-1.0.so.0 without build-id.
                                             Module libusbmuxd-2.0.so.7 without build-id.
                                             Module libGLdispatch.so.0 without build-id.
                                             Module libpcre2-16.so.0 without build-id.
                                             Module libb2.so.1 without build-id.
                                             Module libdouble-conversion.so.3 without build-id.
                                             Module libicudata.so.76 without build-id.
                                             Module libicuuc.so.76 without build-id.
                                             Module libicui18n.so.76 without build-id.
                                             Module libfreetype.so.6 without build-id.
                                             Module libmd4c.so.0 without build-id.
                                             Module libharfbuzz.so.0 without build-id.
                                             Module libpng16.so.16 without build-id.
                                             Module libfontconfig.so.1 without build-id.
                                             Module libEGL.so.1 without build-id.
                                             Module libvulkan.so without build-id.
                                             Module libproxy.so.1 without build-id.
                                             Module libz.so.1 without build-id.
                                             Module libzstd.so.1 without build-id.
                                             Module libbrotlidec.so.1 without build-id.
                                             Module libgssapi_krb5.so.2 without build-id.
                                             Module libgomp.so.1 without build-id.
                                             Module libxcb-keysyms.so.1 without build-id.
                                             Module libXfixes.so.3 without build-id.
                                             Module libxcb-res.so.0 without build-id.
                                             Module libcanberra.so.0 without build-id.
                                             Module libplist-2.0.so.4 without build-id.
                                             Module libimobiledevice-1.0.so.6 without build-id.
                                             Module libattr.so.1 without build-id.
                                             Module libacl.so.1 without build-id.
                                             Module libXdmcp.so.6 without build-id.
                                             Module libffi.so.8 without build-id.
                                             Module libXau.so.6 without build-id.
                                             Module libXext.so.6 without build-id.
                                             Module libgcc_s.so.1 without build-id.
                                             Module libstdc++.so.6 without build-id.
                                             Module libOpenGL.so.0 without build-id.
                                             Module libGLX.so.0 without build-id.
                                             Module libxkbcommon.so.0 without build-id.
                                             Module libX11.so.6 without build-id.
                                             Module libxcb-randr.so.0 without build-id.
                                             Module libxcb.so.1 without build-id.
                                             Stack trace of thread 3818:
                                             #0  0x00007fc06f89fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                             #1  0x00007fc06f84265e raise (libc.so.6 + 0x4265e)
                                             #2  0x00007fc06f829350 abort (libc.so.6 + 0x29350)
                                             #3  0x00007fc0700d7342 _Z6qAbortv (libQt6Core.so.6 + 0xd7342)
                                             #4  0x00007fc07012ff81 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x12ff81)
                                             #5  0x00007fc0700d8bd2 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xd8bd2)
                                             #6  0x00007fc070948877 _ZL13init_platformRK7QStringS1_S1_RiPPc.cold (libQt6Gui.so.6 + 0x148877)
                                             #7  0x00007fc070a03a82 _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt6Gui.so.6 + 0x203a82)
                                             #8  0x00007fc070a046e0 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt6Gui.so.6 + 0x2046e0)
                                             #9  0x00007fc0701c787d _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x1c787d)
                                             #10 0x00007fc070a092dd _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x2092dd)
                                             #11 0x00007fc072fad5b5 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x1ad5b5)
                                             #12 0x000055e4b5fdc7ce main (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x357ce)
                                             #13 0x00007fc06f82b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                             #14 0x00007fc06f82b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                             #15 0x000055e4b5fdd3e5 _start (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x363e5)
                                             ELF object binary architecture: AMD x86-64
Mär 03 10:57:21 Yon systemd[3270]: plasma-plasmashell.service: Main process exited, code=dumped, status=6/ABRT
Mär 03 10:57:21 Yon systemd[3270]: plasma-plasmashell.service: Failed with result 'core-dump'.
Mär 03 10:57:21 Yon systemd[3270]: Failed to start KDE Plasma Workspace.
Mär 03 10:57:21 Yon systemd[3270]: plasma-plasmashell.service: Scheduled restart job, restart counter is at 1.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`


### Notify maintainers

@K900 
@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496163
