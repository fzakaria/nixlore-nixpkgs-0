From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: maliit-keyboard-2.3.1-unstable-2024-09-04
Date: Wed, 03 Jun 2026 23:44:05 +0000
Message-ID: <527786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527786
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I constantly receive a random crash

I have maliit installed, and it'll randomly crash while using KDE Plasma.

However, maliit stays open, and I can still access and use it in normal use.

### Steps to reproduce

Have maliit installed on your device. Have a touch screen-friendly device.

### Expected behaviour

The crash will occur at random

### Screenshots

_No response_

### Relevant log output

```console
PID: 22671 (..maliit-keyboa)
           UID: 1000 (nprevail)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-06-03 16:40:19 PDT (8s ago)
  Command Line: /run/current-system/sw/bin/maliit-keyboard
    Executable: /nix/store/sizv8c06i35bzqg7m5m1ck6bijpd05hj-maliit-keyboard-2.3.1-unstable-2024-09-04/bin/..maliit-keyboard-wrapped-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-kwin_wayland.service
          Unit: user@1000.service
     User Unit: plasma-kwin_wayland.service
         Slice: user-1000.slice
     Owner UID: 1000 (nprevail)
       Boot ID: 9f9fe189a83445ea9031b353892fda9a
    Machine ID: 850969cb15c04373a6b35f6ed855b319
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2e\x2emaliit-keyboa.1000.9f9fe189a83445ea9031b353892fda9a.22671.1780530019000000.zst (present)
  Size on Disk: 4.5M
       Message: Process 22671 (..maliit-keyboa) of user 1000 dumped core.
                
                Module /nix/store/sizv8c06i35bzqg7m5m1ck6bijpd05hj-maliit-keyboard-2.3.1-unstable-2024-09-04/bin/..maliit-keyboard-wrapped-wrapped without build-id.
                Module libinputpanel-shell.so without build-id.
                Module libjpeg.so.62 without build-id.
                Module libqjpeg.so without build-id.
                Module libqico.so without build-id.
                Module libqgif.so without build-id.
                Module libqsvg.so without build-id.
                Module libqquicklayoutsplugin.so without build-id.
                Module libwindowplugin.so without build-id.
                Module libqtquicktemplates2plugin.so without build-id.
                Module libqtquickcontrols2plugin.so without build-id.
                Module libqnmbearer.so without build-id.
                Module libqgenericbearer.so without build-id.
                Module libQt5QmlWorkerScript.so.5 without build-id.
                Module libqtquick2plugin.so without build-id.
                Module libqconnmanbearer.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libncursesw.so.6 without build-id.
                Module libhunspell-1.7.so.0 without build-id.
                Module libenplugin.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libgbm.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libqt-plugin-wayland-egl.so without build-id.
                Module liblzma.so.5 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libKF5Archive.so.5 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libKF5GlobalAccel.so.5 without build-id.
                Module libKF5DBusAddons.so.5 without build-id.
                Module libKF5Crash.so.5 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libdbusmenu-qt5.so.2 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libKF5CoreAddons.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libQt5X11Extras.so.5 without build-id.
                Module libKF5ConfigCore.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libKF5Solid.so.5 without build-id.
                Module libKF5ItemViews.so.5 without build-id.
                Module libKF5Codecs.so.5 without build-id.
                Module libKF5WidgetsAddons.so.5 without build-id.
                Module libKF5AuthCore.so.5 without build-id.
                Module libKF5Auth.so.5 without build-id.
                Module libKF5ConfigGui.so.5 without build-id.
                Module libKF5GuiAddons.so.5 without build-id.
                Module libKF5I18n.so.5 without build-id.
                Module libKF5ConfigWidgets.so.5 without build-id.
                Module libKF5IconThemes.so.5 without build-id.
                Module libKF5XmlGui.so.5 without build-id.
                Module libKF5Bookmarks.so.5 without build-id.
                Module libKF5Completion.so.5 without build-id.
                Module libKF5Service.so.5 without build-id.
                Module libKF5JobWidgets.so.5 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libKF5WaylandClient.so.5 without build-id.
                Module libKF5WindowSystem.so.5 without build-id.
                Module libKF5Notifications.so.5 without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libexpat.so.1 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libqwayland-generic.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libGLX.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpulse-mainloop-glib.so.0 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libGL.so.1 without build-id.
                Module libQt5QuickTemplates2.so.5 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Feedback.so.0 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Multimedia.so.5 without build-id.
                Module libQt5Qml.so.5 without build-id.
                Module libQt5QmlModels.so.5 without build-id.
                Module libQt5Quick.so.5 without build-id.
                Module libmaliit-plugins.so.2 without build-id.
                Module libQt5QuickControls2.so.5 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Stack trace of thread 22671:
                #0  0x00007cb89b36e550 _ZN5QUtf816convertToUnicodeEP5QCharPKci (libQt5Core.so.5 + 0x36e550)
                #1  0x00007cb89b36e944 _ZN5QUtf816convertToUnicodeEPKci (libQt5Core.so.5 + 0x36e944)
                #2  0x00007cb89b18cb25 _ZN7QString15fromUtf8_helperEPKci (libQt5Core.so.5 + 0x18cb25)
                #3  0x00007cb89d072c56 _ZN6Maliit7Wayland18InputMethodContext44zwp_input_method_context_v1_surrounding_textERK7QStringjj (libmaliit-plugins.so.2 + 0xa2c56)
                #4  0x00007cb89d077658 _ZN9QtWayland27zwp_input_method_context_v123handle_surrounding_textEPvP27zwp_input_method_context_v1PKcjj (libmaliit-plugins.so.2 + 0xa7658)
                #5  0x00007cb89bee2052 ffi_call_unix64 (libffi.so.8 + 0xa052)
                #6  0x00007cb89bee075c ffi_call_int (libffi.so.8 + 0x875c)
                #7  0x00007cb89bee12ae ffi_call (libffi.so.8 + 0x92ae)
                #8  0x00007cb89c230b4c wl_closure_invoke (libwayland-client.so.0 + 0xbb4c)
                #9  0x00007cb89c22c10c dispatch_event (libwayland-client.so.0 + 0x710c)
                #10 0x00007cb89c22d4bb wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x84bb)
                #11 0x00007cb896527276 _ZN15QtWaylandClient15QWaylandDisplay13flushRequestsEv (libQt5WaylandClient.so.5 + 0x7a276)
                #12 0x00007cb89b3484b5 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x3484b5)
                #13 0x00007cb89b36aae5 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aae5)
                #14 0x00007cb89b3092ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #15 0x00007cb89b312534 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x312534)
                #16 0x000062257c86a7c3 main (/nix/store/sizv8c06i35bzqg7m5m1ck6bijpd05hj-maliit-keyboard-2.3.1-unstable-2024-09-04/bin/..maliit-keyboard-wrapped-wrapped + 0x127c3)
                #17 0x00007cb89a82b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #18 0x00007cb89a82b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #19 0x000062257c86a8a5 _start (/nix/store/sizv8c06i35bzqg7m5m1ck6bijpd05hj-maliit-keyboard-2.3.1-unstable-2024-09-04/bin/..maliit-keyboard-wrapped-wrapped + 0x128a5)
                
                Stack trace of thread 22694:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007cb89c143a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x00007cb89c338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22678:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22692:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89401886d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007cb89c338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22673:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb89b0f239c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf239c)
                #5  0x00007cb89652bc06 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec06)
                #6  0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22676:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22672:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89b36aaa3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aaa3)
                #7  0x00007cb89b3092ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #8  0x00007cb89b0eaa2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #9  0x00007cb89d1057e3 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197e3)
                #10 0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #11 0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22679:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22674:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a91778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007cb89652bc59 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec59)
                #5  0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #6  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22709:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb89b0f239c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf239c)
                #5  0x00007cb89cc23f97 _ZN15QSGRenderThread27processEventsAndWaitForMoreEv (libQt5Quick.so.5 + 0x223f97)
                #6  0x00007cb89cc26649 _ZN15QSGRenderThread3runEv (libQt5Quick.so.5 + 0x226649)
                #7  0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #8  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22689:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89b36aaa3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aaa3)
                #7  0x00007cb89b3092ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #8  0x00007cb89b0eaa2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #9  0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #10 0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22691:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89c304b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x00007cb89c338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22690:
                #0  0x00007cb89a92320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007cb89c338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007cb89c2c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007cb89c338ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x00007cb89c338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22677:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22704:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22693:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a91778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007cb89a5376e4 poll_func (libpulse.so.0 + 0x386e4)
                #5  0x00007cb89a528001 pa_mainloop_poll (libpulse.so.0 + 0x29001)
                #6  0x00007cb89a528701 pa_mainloop_iterate (libpulse.so.0 + 0x29701)
                #7  0x00007cb89a5287d0 pa_mainloop_run (libpulse.so.0 + 0x297d0)
                #8  0x00007cb89a5377c9 thread (libpulse.so.0 + 0x387c9)
                #9  0x00007cb8971dcba7 internal_thread_func (libpulsecommon-17.0.so + 0x61ba7)
                #10 0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22696:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89b36aaa3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aaa3)
                #7  0x00007cb89b3092ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #8  0x00007cb89b0eaa2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #9  0x00007cb89c75d6f4 _ZN17QQmlThreadPrivate3runEv (libQt5Qml.so.5 + 0x35d6f4)
                #10 0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #11 0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22680:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22697:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007cb89a917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007cb89c304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007cb89c304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007cb89b36aaa3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aaa3)
                #7  0x00007cb89b3092ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #8  0x00007cb89b0eaa2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #9  0x00007cb89b0ebf14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #10 0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22681:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22682:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22706:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22707:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22703:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22708:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 22705:
                #0  0x00007cb89a8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007cb89a89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007cb89a89a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007cb89a89d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007cb884f46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007cb884ef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007cb884f46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007cb89a89dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007cb89a92563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (743.9 KiB download, 12.1 MiB unpacked):
  /nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47
  /nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01
  /nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
  /nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47' from 'https://cache.nixos.org'...
copying path '/nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/527786
