From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kde: Plasma 6.5 plasmashell-wr crashing on launch
Date: Tue, 28 Oct 2025 08:54:48 +0000
Message-ID: <456405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456405
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When upgrading to Plasma 6.5 and logging in, all my apps and KDE shortcuts all load, but the plasma shell itself fails to launch. I've checked journalctl to confirm it is plasma crashing, but im not entirely sure what the root issue could be

### Steps to reproduce

Upgrade to plasma 6.5

### Expected behaviour

plasmashell should launch and I should be able to see the workspace

### Screenshots

_No response_

### Relevant log output

```console
-- one of the few crashes I found, can send the entire system dump if requested


Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:29:59 puppypc systemd-timesyncd[488]: Network configuration changed, trying to establish connection.
Oct 28 18:30:00 puppypc steam-runtime-steam-remote[5191]: steam-runtime-steam-remote: Steam is not running: No such device or address
Oct 28 18:30:00 puppypc avahi-daemon[973]: Joining mDNS multicast group on interface wlp13s0.IPv4 with address 192.168.0.26.
Oct 28 18:30:00 puppypc avahi-daemon[973]: New relevant interface wlp13s0.IPv4 for mDNS.
Oct 28 18:30:00 puppypc mullvad-daemon[2020]: [mullvad_daemon::api][INFO] Detecting changes to offline state - Online(Ipv4)
Oct 28 18:30:00 puppypc mullvad-daemon[2020]: [mullvad_api::availability][DEBUG] Resuming API requests due to coming online
Oct 28 18:30:00 puppypc mullvad-daemon[2020]: [mullvad_api::access][DEBUG] Fetching access token for an account
Oct 28 18:30:00 puppypc systemd-resolved[895]: wlp13s0: Bus client set default route setting: yes
Oct 28 18:30:00 puppypc systemd-resolved[895]: wlp13s0: Bus client set DNS server list to: 192.168.0.74
Oct 28 18:30:00 puppypc systemd-coredump[4888]: [🡕] Process 4374 (.plasmashell-wr) of user 1000 dumped core.
                                                
                                                Module libsamplerate.so.0 without build-id.
                                                Module libdecor-0.so.0 without build-id.
                                                Module libjack.so.0 without build-id.
                                                Module libusb-1.0.so.0 without build-id.
                                                Module libXi.so.6 without build-id.
                                                Module libSDL3.so.0 without build-id.
                                                Module libFLAC.so.14 without build-id.
                                                Module libjpeg.so.62 without build-id.
                                                Module libsndfile.so.1 without build-id.
                                                Module libv4lconvert.so.0 without build-id.
                                                Module libdvdcss.so.2 without build-id.
                                                Module libcjson.so.1 without build-id.
                                                Module libmbedcrypto.so.16 without build-id.
                                                Module libnettle.so.8 without build-id.
                                                Module libhogweed.so.6 without build-id.
                                                Module libtasn1.so.6 without build-id.
                                                Module libp11-kit.so.0 without build-id.
                                                Module libmpg123.so.0 without build-id.
                                                Module libnuma.so.1 without build-id.
                                                Module libvmaf.so.3 without build-id.
                                                Module libsharpyuv.so.0 without build-id.
                                                Module libpulsecommon-17.0.so without build-id.
                                                Module libatomic.so.1 without build-id.
                                                Module libncursesw.so.6 without build-id.
                                                Module libreadline.so.8 without build-id.
                                                Module libv4l2.so.0 without build-id.
                                                Module libSDL2-2.0.so.0 without build-id.
                                                Module libdvdread.so.8 without build-id.
                                                Module libsoxr.so.0 without build-id.
                                                Module libdovi.so.3 without build-id.
                                                Module libshaderc_shared.so.1 without build-id.
                                                Module libunwind.so.8 without build-id.
                                                Module libssh.so.4 without build-id.
                                                Module libsrt.so.1.5 without build-id.
                                                Module librist.so.4 without build-id.
                                                Module libgnutls.so.30 without build-id.
                                                Module libgmp.so.10 without build-id.
                                                Module libopenmpt.so.0 without build-id.
                                                Module libOpenCL.so.1 without build-id.
                                                Module libvidstab.so.1.2 without build-id.
                                                Module libpostproc.so.58 without build-id.
                                                Module libxvidcore.so.4 without build-id.
                                                Module libx265.so.215 without build-id.
                                                Module libx264.so.164 without build-id.
                                                Module libwebp.so.7 without build-id.
                                                Module libvorbisenc.so.2 without build-id.
                                                Module libtheoradec.so.2 without build-id.
                                                Module libtheoraenc.so.2 without build-id.
                                                Module libSvtAv1Enc.so.3 without build-id.
                                                Module libspeex.so.1 without build-id.
                                                Module libopus.so.0 without build-id.
                                                Module libopenjp2.so.7 without build-id.
                                                Module libmp3lame.so.0 without build-id.
                                                Module libaom.so.3 without build-id.
                                                Module libzvbi.so.0 without build-id.
                                                Module libdav1d.so.7 without build-id.
                                                Module libwebpmux.so.3 without build-id.
                                                Module libvpx.so.11 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libvdpau.so.1 without build-id.
                                                Module libva-x11.so.2 without build-id.
                                                Module libva-wayland.so.2 without build-id.
                                                Module libva.so.2 without build-id.
                                                Module libva-drm.so.2 without build-id.
                                                Module libXrandr.so.2 without build-id.
                                                Module libXpresent.so.1 without build-id.
                                                Module libXss.so.1 without build-id.
                                                Module libdisplay-info.so.2 without build-id.
                                                Module libcaca.so.0 without build-id.
                                                Module libpulse.so.0 without build-id.
                                                Module libpipewire-0.3.so.0 without build-id.
                                                Module libopenal.so.1 without build-id.
                                                Module libasound.so.2 without build-id.
                                                Module libzimg.so.2 without build-id.
                                                Module libuchardet.so.0 without build-id.
                                                Module librubberband.so.3 without build-id.
                                                Module liblua.so.5.2 without build-id.
                                                Module libbluray.so.2 without build-id.
                                                Module libavdevice.so.61 without build-id.
                                                Module libarchive.so.13 without build-id.
                                                Module liblcms2.so.2 without build-id.
                                                Module libmujs.so without build-id.
                                                Module libdvdnav.so.4 without build-id.
                                                Module libswscale.so.8 without build-id.
                                                Module libswresample.so.5 without build-id.
                                                Module libplacebo.so.351 without build-id.
                                                Module libavutil.so.59 without build-id.
                                                Module libavformat.so.61 without build-id.
                                                Module libavfilter.so.10 without build-id.
                                                Module libavcodec.so.61 without build-id.
                                                Module libass.so.9 without build-id.
                                                Module liblz4.so.1 without build-id.
                                                Module libmpv.so.2 without build-id.
                                                Module libxcb-shape.so.0 without build-id.
                                                Module libxcb-render.so.0 without build-id.
                                                Module libxcb-composite.so.0 without build-id.
                                                Module libxcb-damage.so.0 without build-id.
                                                Module darkly6.so without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module libxml2.so.16 without build-id.
                                                Module libdrm_intel.so.1 without build-id.
                                                Module libdrm_amdgpu.so.1 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libxcb-sync.so.1 without build-id.
                                                Module libsensors.so.5 without build-id.
                                                Module libxcb-shm.so.0 without build-id.
                                                Module libxcb-xfixes.so.0 without build-id.
                                                Module libX11-xcb.so.1 without build-id.
                                                Module libxcb-present.so.0 without build-id.
                                                Module libxcb-dri3.so.0 without build-id.
                                                Module libgbm.so.1 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libXrender.so.1 without build-id.
                                                Module libXcursor.so.1 without build-id.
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
                                                Module libgomp.so.1 without build-id.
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
                                                Module libcap.so.2 without build-id.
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
                                                Stack trace of thread 4374:
                                                #0  0x00007f38dde9caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                                #1  0x00007f38dde4190e raise (libc.so.6 + 0x4190e)
                                                #2  0x00007f38e2358703 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x5703)
                                                #3  0x00007f38dde419c0 __restore_rt (libc.so.6 + 0x419c0)
                                                #4  0x00007f38e055a742 _ZN10QQmlThread26internalCallMethodInThreadEPNS_7MessageE (libQt6Qml.so.6 + 0x55a74>
                                                #5  0x00007f38e04b7d93 _ZN14QQmlTypeLoader4loadERK14QQmlRefPointerI12QQmlDataBlobENS_4ModeE (libQt6Qml.so.>
                                                #6  0x00007f38e04b8690 _ZN14QQmlTypeLoader7getTypeERK4QUrlNS_4ModeE (libQt6Qml.so.6 + 0x4b8690)
                                                #7  0x00007f38e0372cdd _ZN20QQmlComponentPrivate7loadUrlERK4QUrlN13QQmlComponent15CompilationModeE (libQt6>
                                                #8  0x00007f38e271196b _ZN11PlasmaQuick22SharedQmlEnginePrivate12beginExecuteERK4QUrl (libPlasmaQuick.so.6>
                                                #9  0x00007f38e273daa9 _ZN13WallpaperItem13loadWallpaperEP15ContainmentItem (libPlasmaQuick.so.6 + 0x97aa9)
                                                #10 0x00007f38e2730eb8 _ZN15ContainmentItem13loadWallpaperEv.part.0 (libPlasmaQuick.so.6 + 0x8aeb8)
                                                #11 0x00007f38e2731239 _ZN15ContainmentItem10itemChangeEN10QQuickItem10ItemChangeERKNS0_14ItemChangeDataE >
                                                #12 0x00007f38e0a3900e _ZN17QQuickItemPrivate9refWindowEP12QQuickWindow (libQt6Quick.so.6 + 0x23900e)
                                                #13 0x00007f38e0a394ff _ZN10QQuickItem13setParentItemEPS_ (libQt6Quick.so.6 + 0x2394ff)
                                                #14 0x00007f38e2700cae _ZN11PlasmaQuick22ContainmentViewPrivate14setContainmentEPN6Plasma11ContainmentE (l>
                                                #15 0x00005652cd3ed55a _ZN11ShellCorona9addOutputEP7QScreen (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-p>
                                                #16 0x00005652cd3fff08 _ZN11ShellCorona4loadEv (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspa>
                                                #17 0x00007f38de82bd3e _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22bd3e)
                                                #18 0x00007f38e1c3387f _ZN11KActivities8Consumer20serviceStatusChangedENS0_13ServiceStatusE (libPlasmaActi>
                                                #19 0x00007f38de82bd3e _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22bd3e)
                                                #20 0x00007f38e1c517d3 _ZN11KActivities15ActivitiesCache16setAllActivitiesERK5QListI12ActivityInfoE (libPl>
                                                #21 0x00007f38e1c585f6 _ZN11KActivities15ActivitiesCache17passInfoFromReplyI5QListI12ActivityInfoEMS0_FvRK>
                                                #22 0x00007f38de82c018 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22c018)
                                                #23 0x00007f38dedc5a71 _ZN23QDBusPendingCallWatcher8finishedEPS_ (libQt6DBus.so.6 + 0xa4a71)
                                                #24 0x00007f38de81cafa _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x21cafa)
                                                #25 0x00007f38e15a4a4d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1>
                                                #26 0x00007f38de7bd0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bd0c>
                                                #27 0x00007f38de7c086d _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core>
                                                #28 0x00007f38deafcfbf _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4fcfbf)
                                                #29 0x00007f38dd6f5f2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f2d)
                                                #30 0x00007f38dd6f8278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65278)
                                                #31 0x00007f38dd6f8b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                                                #32 0x00007f38deafc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE>
                                                #33 0x00007f38de7cae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                                #34 0x00007f38de7c5d81 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c5d81)
                                                #35 0x00005652cd3a603e main (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/bin/.plasm>
                                                #36 0x00007f38dde2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #37 0x00007f38dde2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #38 0x00005652cd3a6195 _start (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/bin/.pla>
                                                
                                                Stack trace of thread 4388:
                                                #12 0x00007f38e0a3900e _ZN17QQuickItemPrivate9refWindowEP12QQuickWindow (libQt6Quick.so.6 + 0x23900e)
                                                #13 0x00007f38e0a394ff _ZN10QQuickItem13setParentItemEPS_ (libQt6Quick.so.6 + 0x2394ff)
                                                #14 0x00007f38e2700cae _ZN11PlasmaQuick22ContainmentViewPrivate14setContainmentEPN6Plasma11ContainmentE (l>
                                                #15 0x00005652cd3ed55a _ZN11ShellCorona9addOutputEP7QScreen (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-p>
                                                #16 0x00005652cd3fff08 _ZN11ShellCorona4loadEv (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspa>
                                                #17 0x00007f38de82bd3e _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22bd3e)
                                                #18 0x00007f38e1c3387f _ZN11KActivities8Consumer20serviceStatusChangedENS0_13ServiceStatusE (libPlasmaActi>
                                                #19 0x00007f38de82bd3e _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22bd3e)
                                                #20 0x00007f38e1c517d3 _ZN11KActivities15ActivitiesCache16setAllActivitiesERK5QListI12ActivityInfoE (libPl>
                                                #21 0x00007f38e1c585f6 _ZN11KActivities15ActivitiesCache17passInfoFromReplyI5QListI12ActivityInfoEMS0_FvRK>
                                                #22 0x00007f38de82c018 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22c018)
                                                #23 0x00007f38dedc5a71 _ZN23QDBusPendingCallWatcher8finishedEPS_ (libQt6DBus.so.6 + 0xa4a71)
                                                #24 0x00007f38de81cafa _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x21cafa)
                                                #25 0x00007f38e15a4a4d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1>
                                                #26 0x00007f38de7bd0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bd0c>
                                                #27 0x00007f38de7c086d _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core>
                                                #28 0x00007f38deafcfbf _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4fcfbf)
                                                #29 0x00007f38dd6f5f2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f2d)
                                                #30 0x00007f38dd6f8278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65278)
                                                #31 0x00007f38dd6f8b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                                                #32 0x00007f38deafc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE>
                                                #33 0x00007f38de7cae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                                #34 0x00007f38de7c5d81 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c5d81)
                                                #35 0x00005652cd3a603e main (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/bin/.plasm>
                                                #36 0x00007f38dde2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #37 0x00007f38dde2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #38 0x00005652cd3a6195 _start (/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/bin/.pla>
                                                
                                                Stack trace of thread 4388:
                                                #0  0x00007f38ddf1443d __poll (libc.so.6 + 0x11443d)
                                                #1  0x00007f38dfdc6ffd _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9cffd)
                                                #2  0x00007f38de9a8c9c _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a8c9c)
                                                #3  0x00007f38dde9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #4  0x00007f38ddf22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 4382:
                                                #0  0x00007f38ddf14a10 ppoll (libc.so.6 + 0x114a10)
                                                #1  0x00007f38dd6f8368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                                                #2  0x00007f38dd6f8b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                                                #3  0x00007f38deafc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE>
                                                #4  0x00007f38de7cae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                                #5  0x00007f38de8f7a29 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2f7a29)
                                                #6  0x00007f38ded65041 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x44041)
                                                #7  0x00007f38de9a8c9c _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a8c9c)
                                                #8  0x00007f38dde9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007f38ddf22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 4387:
                                                #0  0x00007f38ddf1443d __poll (libc.so.6 + 0x11443d)
                                                #1  0x00007f38dfdc6ffd _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9cffd)
                                                #2  0x00007f38de9a8c9c _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a8c9c)
                                                #3  0x00007f38dde9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #4  0x00007f38ddf22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                ELF object binary architecture: AMD x86-64
░░ Subject: Process 4374 (.plasmashell-wr) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 4374 (.plasmashell-wr) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456405
