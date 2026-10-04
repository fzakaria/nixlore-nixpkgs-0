From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: masterpdfeditor: crash with pdf
Date: Sun, 04 Oct 2026 23:24:10 +0000
Message-ID: <570314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570314
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I open the attached i-131.pdf, the application crashes
[i-131.pdf](https://github.com/user-attachments/files/33037705/i-131.pdf)

### Steps to reproduce

1. Download file https://www.uscis.gov/sites/default/files/document/forms/i-131.pdf
2. Open with masterpdf5

### Expected behaviour

Pdf opens

### Screenshots

_No response_

### Relevant log output

```console
PID: 379415 (masterpdfeditor)
           TID: 379415 (masterpdfeditor)
           UID: 1001 (user)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Sun 2026-10-04 18:05:02 CDT (3s ago)
  Command Line: /nix/store/h03l3myfy9x3c8q7dmd6h13j1hngk7rz-masterpdfeditor-5.9.99/share/masterpdfeditor/masterpdfeditor5
    Executable: /nix/store/h03l3myfy9x3c8q7dmd6h13j1hngk7rz-masterpdfeditor-5.9.99/share/masterpdfeditor/masterpdfeditor5
 Control Group: /user.slice/user-1001.slice/user@1001.service/app.slice/app-net.code\x2dindustry.masterpdfeditor5@c7a145cfab714c7fbe3b3f4a48d6a22d.service
          Unit: user@1001.service
     User Unit: app-net.code\x2dindustry.masterpdfeditor5@c7a145cfab714c7fbe3b3f4a48d6a22d.service
         Slice: user-1001.slice
     Owner UID: 1001 (user)
       Boot ID: 0eb231ed69944cc1bb46ae30c380bbd6
    Machine ID: c5e74002cfe148a7a114c0612a70aa20
      Hostname: lappy
       Storage: /var/lib/systemd/coredump/core.masterpdfeditor.1001.0eb231ed69944cc1bb46ae30c380bbd6.379415.1791155102000000.zst (present)
  Size on Disk: 9M
       Message: Process 379415 (masterpdfeditor) of user 1001 dumped core.
                
                Module libxdg-shell.so without build-id.
                Module libqnmbearer.so without build-id.
                Module libqgenericbearer.so without build-id.
                Module libqconnmanbearer.so without build-id.
                Module libqsvgicon.so without build-id.
                Module libjpeg.so.62 without build-id.
                Module libqjpeg.so without build-id.
                Module libqico.so without build-id.
                Module libqgif.so without build-id.
                Module libqsvg.so without build-id.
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
                Module liblzma.so.5 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libKF5Archive.so.5 without build-id.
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
                Module libQt5QuickTemplates2.so.5 without build-id.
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
                Module libQt5QmlModels.so.5 without build-id.
                Module libQt5Quick.so.5 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libKF5WaylandClient.so.5 without build-id.
                Module libKF5WindowSystem.so.5 without build-id.
                Module libKF5Notifications.so.5 without build-id.
                Module libQt5QuickControls2.so.5 without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libexpat.so.1 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libqwayland-generic.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.78 without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libusb-1.0.so.0 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libnspr4.so without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libGL.so.1 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libQt5Qml.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libpkcs11-helper.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libsane.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Stack trace of thread 379415:
                #0  0x00007dd68cea192c __pthread_kill_implementation (libc.so.6 + 0xa192c)
                #1  0x00007dd68ce428be raise (libc.so.6 + 0x428be)
                #2  0x00007dd68ce2943f abort (libc.so.6 + 0x2943f)
                #3  0x00007dd68ce2a49d __libc_message_impl.cold (libc.so.6 + 0x2a49d)
                #4  0x00007dd68ce3a1f5 __assert_fail (libc.so.6 + 0x3a1f5)
                #5  0x0000000000c15c69 n/a (masterpdfeditor5 + 0x818c69)
                #6  0x0000000000c16d7e n/a (masterpdfeditor5 + 0x819d7e)
                #7  0x0000000000c199d9 n/a (masterpdfeditor5 + 0x81c9d9)
                #8  0x0000000000c1ab49 n/a (masterpdfeditor5 + 0x81db49)
                #9  0x0000000000c1d49f n/a (masterpdfeditor5 + 0x82049f)
                #10 0x0000000000c1dc01 n/a (masterpdfeditor5 + 0x820c01)
                #11 0x0000000000c11c98 n/a (masterpdfeditor5 + 0x814c98)
                #12 0x0000000000c12f65 n/a (masterpdfeditor5 + 0x815f65)
                #13 0x0000000000c37088 n/a (masterpdfeditor5 + 0x83a088)
                #14 0x0000000000c38d00 n/a (masterpdfeditor5 + 0x83bd00)
                #15 0x0000000000c3a622 n/a (masterpdfeditor5 + 0x83d622)
                #16 0x0000000000c38cc2 n/a (masterpdfeditor5 + 0x83bcc2)
                #17 0x0000000000c3aed5 n/a (masterpdfeditor5 + 0x83ded5)
                #18 0x0000000000c37d54 n/a (masterpdfeditor5 + 0x83ad54)
                #19 0x0000000000c38cec n/a (masterpdfeditor5 + 0x83bcec)
                #20 0x0000000000c300ef n/a (masterpdfeditor5 + 0x8330ef)
                #21 0x0000000000bfaa5e n/a (masterpdfeditor5 + 0x7fda5e)
                #22 0x0000000000c74d9a n/a (masterpdfeditor5 + 0x877d9a)
                #23 0x00000000008dcad8 n/a (masterpdfeditor5 + 0x4dfad8)
                #24 0x00000000007a2095 n/a (masterpdfeditor5 + 0x3a5095)
                #25 0x000000000078c0f9 n/a (masterpdfeditor5 + 0x38f0f9)
                #26 0x000000000066951b n/a (masterpdfeditor5 + 0x26c51b)
                #27 0x00000000006782d2 n/a (masterpdfeditor5 + 0x27b2d2)
                #28 0x0000000000678429 n/a (masterpdfeditor5 + 0x27b429)
                #29 0x0000000000678935 n/a (masterpdfeditor5 + 0x27b935)
                #30 0x00000000006792d9 n/a (masterpdfeditor5 + 0x27c2d9)
                #31 0x0000000000f6d4e1 n/a (masterpdfeditor5 + 0xb704e1)
                #32 0x0000000000f6eca3 n/a (masterpdfeditor5 + 0xb71ca3)
                #33 0x00007dd68d5572c3 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x3572c3)
                #34 0x00007dd68e96a500 _ZN7QAction9triggeredEb (libQt5Widgets.so.5 + 0x16a500)
                #35 0x00007dd68e96d445 _ZN7QAction8activateENS_11ActionEventE (libQt5Widgets.so.5 + 0x16d445)
                #36 0x00007dd68eb129a2 _ZN12QMenuPrivate19activateCausedStackERK7QVectorI8QPointerI7QWidgetEEP7QActionNS7_11ActionEventEb (libQt5Widgets.so.5 + 0x3129a2)
                #37 0x00007dd68eb1add2 _ZN12QMenuPrivate14activateActionEP7QActionNS0_11ActionEventEb (libQt5Widgets.so.5 + 0x31add2)
                #38 0x00007dd68e9b9228 _ZN7QWidget5eventEP6QEvent (libQt5Widgets.so.5 + 0x1b9228)
                #39 0x00007dd68e972b98 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172b98)
                #40 0x00007dd68e97aa3f _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x17aa3f)
                #41 0x00007dd68d51f468 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x31f468)
                #42 0x00007dd68e978a5e _ZN19QApplicationPrivate14sendMouseEventEP7QWidgetP11QMouseEventS1_S1_PS1_R8QPointerIS0_Ebb (libQt5Widgets.so.5 + 0x178a5e)
                #43 0x00007dd68e9d508f _ZN13QWidgetWindow16handleMouseEventEP11QMouseEvent (libQt5Widgets.so.5 + 0x1d508f)
                #44 0x00007dd68e9d7fef _ZN13QWidgetWindow5eventEP6QEvent (libQt5Widgets.so.5 + 0x1d7fef)
                #45 0x00007dd68e972b98 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172b98)
                #46 0x00007dd68d51f468 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x31f468)
                #47 0x00007dd68e13803f _ZN22QGuiApplicationPrivate17processMouseEventEPN29QWindowSystemInterfacePrivate10MouseEventE (libQt5Gui.so.5 + 0x13803f)
                #48 0x00007dd68e105144 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Gui.so.5 + 0x105144)
                #49 0x00007dd688b0eae0 _ZL23userEventSourceDispatchP8_GSourcePFiPvES1_ (libQt5WaylandClient.so.5 + 0xb9ae0)
                #50 0x00007dd68b8f8af4 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x65af4)
                #51 0x00007dd68b8fc2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x692c8)
                #52 0x00007dd68b8fcbdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #53 0x00007dd68d57a1b3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x37a1b3)
                #54 0x00007dd68d5167bb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3167bb)
                #55 0x00007dd68d51fc59 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x31fc59)
                #56 0x00000000004db5d9 n/a (masterpdfeditor5 + 0xde5d9)
                #57 0x00007dd68ce2b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #58 0x00007dd68ce2b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #59 0x0000000000554e4a n/a (masterpdfeditor5 + 0x157e4a)
                
                Stack trace of thread 379416:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68b8fc3b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007dd68b8fcbdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x00007dd68d57a1b3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x37a1b3)
                #5  0x00007dd68d5167bb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3167bb)
                #6  0x00007dd68d2edabe _ZN7QThread4execEv (libQt5Core.so.5 + 0xedabe)
                #7  0x00007dd6887837e8 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197e8)
                #8  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #9  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #10 0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379419:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd67cd96a09 cnd_wait (libgallium-26.2.3.so + 0x796a09)
                #4  0x00007dd67cd49f6c util_queue_thread_func (libgallium-26.2.3.so + 0x749f6c)
                #5  0x00007dd67cd96948 impl_thrd_routine (libgallium-26.2.3.so + 0x796948)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379418:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1b905 __poll (libc.so.6 + 0x11b905)
                #2  0x00007dd688ad4217 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7f217)
                #3  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #4  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #5  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379435:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ee72 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9ee72)
                #3  0x00007dd68d2f5f8a _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf5f8a)
                #4  0x00007dd68d2f3948 _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xf3948)
                #5  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379417:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd68d2f600c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xf600c)
                #4  0x00007dd688ad41c6 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7f1c6)
                #5  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379420:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd67cd96a09 cnd_wait (libgallium-26.2.3.so + 0x796a09)
                #4  0x00007dd67cd49f6c util_queue_thread_func (libgallium-26.2.3.so + 0x749f6c)
                #5  0x00007dd67cd96948 impl_thrd_routine (libgallium-26.2.3.so + 0x796948)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379463:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68d575d59 _Z12qt_safe_pollP6pollfdmPK8timespec (libQt5Core.so.5 + 0x375d59)
                #3  0x00007dd68d960d59 _ZNK26QNativeSocketEnginePrivate12nativeSelectEibbPbS0_ (libQt5Network.so.5 + 0x112d59)
                #4  0x00007dd68d95e9f6 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bbiS0_ (libQt5Network.so.5 + 0x1109f6)
                #5  0x00007dd68d94f0d2 _ZN15QAbstractSocket16waitForReadyReadEi (libQt5Network.so.5 + 0x1010d2)
                #6  0x00007dd686a552cb _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF5KIOCore.so.5 + 0x552cb)
                #7  0x00007dd686ab43f1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF5KIOCore.so.5 + 0xb43f1)
                #8  0x00007dd686b8b7ee _ZN3KIO12WorkerThread3runEv (libKF5KIOCore.so.5 + 0x18b7ee)
                #9  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #10 0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #11 0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379421:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd67cd96a09 cnd_wait (libgallium-26.2.3.so + 0x796a09)
                #4  0x00007dd67cd49f6c util_queue_thread_func (libgallium-26.2.3.so + 0x749f6c)
                #5  0x00007dd67cd96948 impl_thrd_routine (libgallium-26.2.3.so + 0x796948)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379422:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd67cd96a09 cnd_wait (libgallium-26.2.3.so + 0x796a09)
                #4  0x00007dd67cd49f6c util_queue_thread_func (libgallium-26.2.3.so + 0x749f6c)
                #5  0x00007dd67cd96948 impl_thrd_routine (libgallium-26.2.3.so + 0x796948)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379429:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68ce9bfe9 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bfe9)
                #2  0x00007dd68ce9ec54 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ec54)
                #3  0x00007dd67cd96a09 cnd_wait (libgallium-26.2.3.so + 0x796a09)
                #4  0x00007dd67cd49f6c util_queue_thread_func (libgallium-26.2.3.so + 0x749f6c)
                #5  0x00007dd67cd96948 impl_thrd_routine (libgallium-26.2.3.so + 0x796948)
                #6  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #7  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379462:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68d575d59 _Z12qt_safe_pollP6pollfdmPK8timespec (libQt5Core.so.5 + 0x375d59)
                #3  0x00007dd68d960d59 _ZNK26QNativeSocketEnginePrivate12nativeSelectEibbPbS0_ (libQt5Network.so.5 + 0x112d59)
                #4  0x00007dd68d95e9f6 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bbiS0_ (libQt5Network.so.5 + 0x1109f6)
                #5  0x00007dd68d94f0d2 _ZN15QAbstractSocket16waitForReadyReadEi (libQt5Network.so.5 + 0x1010d2)
                #6  0x00007dd686a552cb _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF5KIOCore.so.5 + 0x552cb)
                #7  0x00007dd686ab43f1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF5KIOCore.so.5 + 0xb43f1)
                #8  0x00007dd686b8b7ee _ZN3KIO12WorkerThread3runEv (libKF5KIOCore.so.5 + 0x18b7ee)
                #9  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #10 0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #11 0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379434:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68b8fc3b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007dd68b8fcbdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x00007dd68d57a1b3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x37a1b3)
                #5  0x00007dd68d5167bb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3167bb)
                #6  0x00007dd68d2edabe _ZN7QThread4execEv (libQt5Core.so.5 + 0xedabe)
                #7  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #8  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #9  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379436:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68b8fc3b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007dd68b8fcbdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x00007dd68d57a1b3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x37a1b3)
                #5  0x00007dd68d5167bb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3167bb)
                #6  0x00007dd68d2edabe _ZN7QThread4execEv (libQt5Core.so.5 + 0xedabe)
                #7  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #8  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #9  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                
                Stack trace of thread 379433:
                #0  0x00007dd68cea84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                #1  0x00007dd68cf1c0e7 ppoll (libc.so.6 + 0x11c0e7)
                #2  0x00007dd68b8fc3b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007dd68b8fcbdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x00007dd68d57a1b3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x37a1b3)
                #5  0x00007dd68d5167bb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3167bb)
                #6  0x00007dd68d2edabe _ZN7QThread4execEv (libQt5Core.so.5 + 0xedabe)
                #7  0x00007dd68d2efa6c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xefa6c)
                #8  0x00007dd68ce9f7d1 start_thread (libc.so.6 + 0x9f7d1)
                #9  0x00007dd68cf2bb1c __clone3 (libc.so.6 + 0x12bb1c)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`


### Notify maintainers


@CMCDragonkai 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/570314
