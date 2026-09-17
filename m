From: "JustScreaMy" <JustScreaMy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octaveFull: dumped core on undocking/moving widget
Date: Thu, 17 Sep 2026 06:32:48 +0000
Message-ID: <564121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564121
X-GitHub-Login: JustScreaMy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The application crashes when either undocking widget or trying to move widget by dragging it by the widget name 

### Steps to reproduce

1. Launch Octave
2. Try undocking widget
3. Crash should happen

### Expected behaviour

The windows should undock and be either floating or I should be able to reorganize the widgets when dragging by name

### Screenshots

_No response_

### Relevant log output

```console
PID: 7166 (.octave-gui-wra)
           TID: 7166 (.octave-gui-wra)
           UID: 1000 (krop)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SI_TKILL
     Timestamp: Thu 2026-09-17 08:10:05 CEST (57s ago)
  Command Line: /nix/store/n5swcvs712fcaxdbxmydr8mcvm5v673w-octave-11.3.0/libexec/octave/11.3.0/exec/x86_64-pc-linux-gnu/octave-gui --gui
    Executable: /nix/store/n5swcvs712fcaxdbxmydr8mcvm5v673w-octave-11.3.0/libexec/octave/11.3.0/exec/x86_64-pc-linux-gnu/.octave-gui-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.octave.Octave@e6e9ac2868b34e4bb126f54ba8033a47.service
          Unit: user@1000.service
     User Unit: app-org.octave.Octave@e6e9ac2868b34e4bb126f54ba8033a47.service
         Slice: user-1000.slice
     Owner UID: 1000 (krop)
       Boot ID: ec56d0bfa0ce448abc87ebfbcac36767
    Machine ID: e591c11c84b24dda8002115896739da1
      Hostname: lenar
       Storage: /var/lib/systemd/coredump/core.\x2eoctave-gui-wra.1000.ec56d0bfa0ce448abc87ebfbcac36767.7166.1789625405000000.zst (present)
  Size on Disk: 28.3M
       Message: Process 7166 (.octave-gui-wra) of user 1000 dumped core.
                
                Module KF5WindowSystemKWaylandPlugin.so without build-id.
                Module libxdg-shell.so without build-id.
                Module libqjpeg.so without build-id.
                Module libqico.so without build-id.
                Module libqgif.so without build-id.
                Module libqsvg.so without build-id.
                Module libqsqlite.so without build-id.
                Module libqsvgicon.so without build-id.
                Module libKF5Style.so.5 without build-id.
                Module libpciaccess.so.0 without build-id.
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
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libqt-plugin-wayland-egl.so without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libKF5Archive.so.5 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libKF5GlobalAccel.so.5 without build-id.
                Module libKF5DBusAddons.so.5 without build-id.
                Module libKF5Crash.so.5 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libdbusmenu-qt5.so.2 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libQt5QuickTemplates2.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libKF5CoreAddons.so.5 without build-id.
                Module libQt5X11Extras.so.5 without build-id.
                Module libKF5ConfigCore.so.5 without build-id.
                Module libKF5Solid.so.5 without build-id.
                Module libKF5AuthCore.so.5 without build-id.
                Module libKF5Auth.so.5 without build-id.
                Module libKF5Codecs.so.5 without build-id.
                Module libKF5ConfigGui.so.5 without build-id.
                Module libKF5WidgetsAddons.so.5 without build-id.
                Module libKF5GuiAddons.so.5 without build-id.
                Module libKF5I18n.so.5 without build-id.
                Module libKF5ConfigWidgets.so.5 without build-id.
                Module libKF5ItemViews.so.5 without build-id.
                Module libKF5IconThemes.so.5 without build-id.
                Module libKF5XmlGui.so.5 without build-id.
                Module libKF5Bookmarks.so.5 without build-id.
                Module libKF5Completion.so.5 without build-id.
                Module libKF5Service.so.5 without build-id.
                Module libKF5JobWidgets.so.5 without build-id.
                Module libQt5Qml.so.5 without build-id.
                Module libQt5QmlModels.so.5 without build-id.
                Module libQt5Quick.so.5 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libKF5WaylandClient.so.5 without build-id.
                Module libKF5WindowSystem.so.5 without build-id.
                Module libKF5Notifications.so.5 without build-id.
                Module libQt5QuickControls2.so.5 without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libqwayland-generic.so without build-id.
                Module libatomic.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libnuma.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libXi.so.6 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libXext.so.6 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libjxl_cms.so.0.12 without build-id.
                Module libaom.so.3 without build-id.
                Module libde265.so.0 without build-id.
                Module libx265.so.216 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libglut.so.3 without build-id.
                Module libxcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libmetis.so without build-id.
                Module libbz2.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libtiff.so.6 without build-id.
                Module libjxl_threads.so.0.12 without build-id.
                Module libjxl.so.0.12 without build-id.
                Module libheif.so.1 without build-id.
                Module libaec.so.0 without build-id.
                Module libsz.so.2 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.78 without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libncursesw.so.6 without build-id.
                Module libquadmath.so.0 without build-id.
                Module libgfortran.so.5 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libblas.so.3 without build-id.
                Module libqrupdate.so.1 without build-id.
                Module libarpack.so.2 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module liblapack.so.3 without build-id.
                Module libgl2ps.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libGLU.so.1 without build-id.
                Module libGL.so.1 without build-id.
                Module libfftw3f.so.3 without build-id.
                Module libfftw3f_threads.so.3 without build-id.
                Module libfftw3.so.3 without build-id.
                Module libfftw3_threads.so.3 without build-id.
                Module libspqr.so.2 without build-id.
                Module libsuitesparseconfig.so.5 without build-id.
                Module libcxsparse.so.3 without build-id.
                Module libccolamd.so.2 without build-id.
                Module libcolamd.so.2 without build-id.
                Module libcamd.so.2 without build-id.
                Module libamd.so.2 without build-id.
                Module libumfpack.so.5 without build-id.
                Module libcholmod.so.3 without build-id.
                Module libz.so.1 without build-id.
                Module libGraphicsMagick.so.3 without build-id.
                Module libGraphicsMagick++.so.12 without build-id.
                Module libhdf5.so.310 without build-id.
                Module libqscintilla2_qt5.so.15 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libQt5OpenGL.so.5 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libQt5Sql.so.5 without build-id.
                Module libQt5Help.so.5 without build-id.
                Module libreadline.so.8 without build-id.
                Module liboctave.so.13 without build-id.
                Module liboctinterp.so.15 without build-id.
                Module liboctmex.so.1 without build-id.
                Module liboctgui.so.14 without build-id.
                Module .octave-gui-wrapped without build-id.
                Stack trace of thread 7166:
                #0  0x000077e1f113a024 _ZNK7QWindow13surfaceHandleEv (libQt5Gui.so.5 + 0x13a024)
                #1  0x000077e16331d461 _ZNK15QtWaylandClient23QWaylandShmBackingStore13waylandWindowEv (libQt5WaylandClient.so.5 + 0x70461)
                #2  0x000077e16331e111 _ZN15QtWaylandClient23QWaylandShmBackingStore10ensureSizeEv (libQt5WaylandClient.so.5 + 0x71111)
                #3  0x000077e16331e16b _ZN15QtWaylandClient23QWaylandShmBackingStore10beginPaintERK7QRegion (libQt5WaylandClient.so.5 + 0x7116b)
                #4  0x000077e1f133e207 _ZN13QBackingStore10beginPaintERK7QRegion (libQt5Gui.so.5 + 0x33e207)
                #5  0x000077e1f1982c6d _ZN21QWidgetRepaintManager13paintAndFlushEv (libQt5Widgets.so.5 + 0x182c6d)
                #6  0x000077e1f198366f _ZN21QWidgetRepaintManager4syncEP7QWidgetRK7QRegion (libQt5Widgets.so.5 + 0x18366f)
                #7  0x000077e1f19d64b0 _ZN13QWidgetWindow5eventEP6QEvent (libQt5Widgets.so.5 + 0x1d64b0)
                #8  0x000077e1f1972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #9  0x000077e1f501771a _ZN6octave19octave_qapplication6notifyEP7QObjectP6QEvent (liboctgui.so.14 + 0x21771a)
                #10 0x000077e1f0d0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #11 0x000077e1f1137fa0 _ZN22QGuiApplicationPrivate18processExposeEventEPN29QWindowSystemInterfacePrivate11ExposeEventE (libQt5Gui.so.5 + 0x137fa0)
                #12 0x000077e1f1104da4 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Gui.so.5 + 0x104da4)
                #13 0x000077e1633663d0 _ZL23userEventSourceDispatchP8_GSourcePFiPvES1_ (libQt5WaylandClient.so.5 + 0xb93d0)
                #14 0x000077e1e7100c0b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c0b)
                #15 0x000077e1e71041d8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x661d8)
                #16 0x000077e1e7104a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #17 0x000077e1f0d6a463 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36a463)
                #18 0x000077e1f0d098ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3098ab)
                #19 0x000077e1f0d12b34 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x312b34)
                #20 0x000077e1f5011aaf _ZN6octave12base_qobject4execEv (liboctgui.so.14 + 0x211aaf)
                #21 0x000077e1f502470e _ZN6octave14qt_application7executeEv (liboctgui.so.14 + 0x22470e)
                #22 0x000061f1b5ea64b5 main (.octave-gui-wrapped + 0x24b5)
                #23 0x000077e1eca2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #24 0x000077e1eca2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #25 0x000061f1b5ea6785 _start (.octave-gui-wrapped + 0x2785)
                
                Stack trace of thread 7170:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca998ac __futex_abstimed_wait_common (libc.so.6 + 0x998ac)
                #3  0x000077e1eca9c30e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c30e)
                #4  0x000077e150f50d89 cnd_wait (libgallium-26.2.1.so + 0x750d89)
                #5  0x000077e150f041ec util_queue_thread_func (libgallium-26.2.1.so + 0x7041ec)
                #6  0x000077e150f50cb8 impl_thrd_routine (libgallium-26.2.1.so + 0x750cb8)
                #7  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #8  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7169:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1ecb1640e __poll (libc.so.6 + 0x11640e)
                #4  0x000077e16332bc59 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec59)
                #5  0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #6  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #7  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7168:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1ecb1640e __poll (libc.so.6 + 0x11640e)
                #4  0x000077e16332bc59 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7ec59)
                #5  0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #6  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #7  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7167:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1ecb169b6 ppoll (libc.so.6 + 0x1169b6)
                #4  0x000077e1e71042c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                #5  0x000077e1e7104a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #6  0x000077e1f0d6a463 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36a463)
                #7  0x000077e1f0d098ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3098ab)
                #8  0x000077e1f0aeb22e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeb22e)
                #9  0x000077e1e3ad07e3 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197e3)
                #10 0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #11 0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #12 0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7176:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1ecb169fe read (libc.so.6 + 0x1169fe)
                #4  0x000077e1f4f00dc9 _ZN12SelfListener3runEv (liboctgui.so.14 + 0x100dc9)
                #5  0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #6  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #7  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7178:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca998ac __futex_abstimed_wait_common (libc.so.6 + 0x998ac)
                #3  0x000077e1eca9c30e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c30e)
                #4  0x000077e1f0af2bfc _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf2bfc)
                #5  0x000077e1f1bce60c _ZN17QFileInfoGatherer3runEv (libQt5Widgets.so.5 + 0x3ce60c)
                #6  0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #7  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #8  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7180:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1eca42e45 __sigtimedwait (libc.so.6 + 0x42e45)
                #4  0x000077e1eca424d0 sigwait (libc.so.6 + 0x424d0)
                #5  0x000077e1f32c7afd _ZL14signal_watcherPv (liboctave.so.13 + 0x12c7afd)
                #6  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #7  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7171:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca998ac __futex_abstimed_wait_common (libc.so.6 + 0x998ac)
                #3  0x000077e1eca9c30e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c30e)
                #4  0x000077e150f50d89 cnd_wait (libgallium-26.2.1.so + 0x750d89)
                #5  0x000077e150f041ec util_queue_thread_func (libgallium-26.2.1.so + 0x7041ec)
                #6  0x000077e150f50cb8 impl_thrd_routine (libgallium-26.2.1.so + 0x750cb8)
                #7  0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #8  0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                
                Stack trace of thread 7179:
                #0  0x000077e1ecaa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                #1  0x000077e1eca9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                #2  0x000077e1eca991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                #3  0x000077e1ecb20d51 pselect (libc.so.6 + 0x120d51)
                #4  0x000077e1f536ffb1 _rl_timeout_select (libreadline.so.8 + 0x3bfb1)
                #5  0x000077e1f537041e rl_gather_tyi (libreadline.so.8 + 0x3c41e)
                #6  0x000077e1f53708f5 rl_read_key (libreadline.so.8 + 0x3c8f5)
                #7  0x000077e1f534ff0d readline_internal_char (libreadline.so.8 + 0x1bf0d)
                #8  0x000077e1f5350a05 readline (libreadline.so.8 + 0x1ca05)
                #9  0x000077e1f3280c61 _ZN6octave12gnu_readline11do_readlineERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERb (liboctave.so.13 + 0x1280c61)
                #10 0x000077e1f328636a _ZN6octave14command_editor8readlineERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERb (liboctave.so.13 + 0x128636a)
                #11 0x000077e1f45e6a86 _ZN6octave12input_system17interactive_inputERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERb (liboctinterp.so.15 + 0xfe6a86)
                #12 0x000077e1f45e94ec _ZN6octave11base_reader11octave_getsERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERb (liboctinterp.so.15 + 0xfe94ec)
                #13 0x000077e1f45efe4c _ZN6octave15terminal_reader9get_inputERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERb (liboctinterp.so.15 + 0xfefe4c)
                #14 0x000077e1f417d5aa _ZN6octave11push_parser3runEv (liboctinterp.so.15 + 0xb7d5aa)
                #15 0x000077e1f41c2831 _ZN6octave14tree_evaluator4replEv (liboctinterp.so.15 + 0xbc2831)
                #16 0x000077e1f45fbac8 _ZN6octave11interpreter7executeEv (liboctinterp.so.15 + 0xffbac8)
                #17 0x000077e1f4fbd84d _ZN6octave19interpreter_qobject7executeEv (liboctgui.so.14 + 0x1bd84d)
                #18 0x000077e1f0d3b7b3 _ZN7QObject5eventEP6QEvent (libQt5Core.so.5 + 0x33b7b3)
                #19 0x000077e1f1972277 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172277)
                #20 0x000077e1f501771a _ZN6octave19octave_qapplication6notifyEP7QObjectP6QEvent (liboctgui.so.14 + 0x21771a)
                #21 0x000077e1f0d0b0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30b0c8)
                #22 0x000077e1f0d0e83e _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt5Core.so.5 + 0x30e83e)
                #23 0x000077e1f0d6ad2b _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt5Core.so.5 + 0x36ad2b)
                #24 0x000077e1e7100c0b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c0b)
                #25 0x000077e1e71041d8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x661d8)
                #26 0x000077e1e7104a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #27 0x000077e1f0d6a463 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36a463)
                #28 0x000077e1f0d098ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3098ab)
                #29 0x000077e1f0aeb22e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeb22e)
                #30 0x000077e1f0aec6fe _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xec6fe)
                #31 0x000077e1eca9ce73 start_thread (libc.so.6 + 0x9ce73)
                #32 0x000077e1ecb242bc __clone3 (libc.so.6 + 0x1242bc)
                ELF object binary architecture: AMD x86-64
```

### Additional context

Im using KDE Plasma as my DE and i have installed custom octave packages like this
```nix
(octaveFull.withPackages (
    ps: with ps; [
          octavePackages.signal
    ]
))
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260831.34ab990`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fmasn49f010z71q951x7l7cbyld8p4fl-source`

### Notify maintainers

@7c6f434c @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564121
