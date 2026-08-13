From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [unstable] qpwgraph: Random crashes
Date: Thu, 13 Aug 2026 17:26:42 +0000
Message-ID: <552356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552356
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

           PID: 2667 (.qpwgraph-wrapp)
           UID: 1000 (nprevail)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2026-08-13 10:20:56 PDT (8s ago)
  Command Line: /run/current-system/sw/bin/qpwgraph
    Executable: /nix/store/9sgss05zzxk3ajhs3y69l5slbj1qgax4-qpwgraph-1.0.3/bin/.qpwgraph-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.rncbc.qpwgraph@589dd69e6d7540e9bced89630155e5fd.service
          Unit: user@1000.service
     User Unit: app-org.rncbc.qpwgraph@589dd69e6d7540e9bced89630155e5fd.service
         Slice: user-1000.slice
     Owner UID: 1000 (nprevail)
       Boot ID: 07ed3d55e6d745e4ac79349ff84b9ab0
    Machine ID: 3aabad7eccfe46b28f29a76448eb05f3
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2eqpwgraph-wrapp.1000.07ed3d55e6d745e4ac79349ff84b9ab0.2667.1786641656000000.zst (present)
  Size on Disk: 5.2M
       Message: Process 2667 (.qpwgraph-wrapp) of user 1000 dumped core.
                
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
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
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
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libduktape.so.207 without build-id.
                Module libgomp.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libxcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.78 without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libX11.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libz.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module .qpwgraph-wrapped without build-id.
                Stack trace of thread 2667:
                #0  0x00005b3b20f8458a _ZN13qpwgraph_port13removeConnectEP16qpwgraph_connect (.qpwgraph-wrapped + 0x5058a)
                #1  0x00005b3b20f80bdd _ZN16qpwgraph_connect10disconnectEv (.qpwgraph-wrapped + 0x4cbdd)
                #2  0x00005b3b20f9a7c8 _ZN13qpwgraph_sect10removeItemEP13qpwgraph_item (.qpwgraph-wrapped + 0x667c8)
                #3  0x00005b3b20f9aaeb _ZN13qpwgraph_sect10resetItemsEj (.qpwgraph-wrapped + 0x66aeb)
                #4  0x00005b3b20f9d7dc _ZN17qpwgraph_pipewire11updateItemsEv (.qpwgraph-wrapped + 0x697dc)
                #5  0x00005b3b20fc758f _ZN13qpwgraph_main7refreshEv (.qpwgraph-wrapped + 0x9358f)
                #6  0x00007e9f066347ff _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2347ff)
                #7  0x00007e9f06643224 _ZN16QSingleShotTimer10timerEventEP11QTimerEvent (libQt6Core.so.6 + 0x243224)
                #8  0x00007e9f066242f5 _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x2242f5)
                #9  0x00007e9f07fa9eaf _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a9eaf)
                #10 0x00007e9f065c0318 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1c0318)
                #11 0x00007e9f067bbde9 _ZN14QTimerInfoList14activateTimersEv (libQt6Core.so.6 + 0x3bbde9)
                #12 0x00007e9f069152d9 _ZL19timerSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x5152d9)
                #13 0x00007e9f05f00c0b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c0b)
                #14 0x00007e9f05f041d8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x661d8)
                #15 0x00007e9f05f04a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #16 0x00007e9f069155ed _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x5155ed)
                #17 0x00007e9f065ce4ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1ce4ab)
                #18 0x00007e9f065c9879 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c9879)
                #19 0x00005b3b20f5e594 main (.qpwgraph-wrapped + 0x2a594)
                #20 0x00007e9f05c2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #21 0x00007e9f05c2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #22 0x00005b3b20f5e685 _start (.qpwgraph-wrapped + 0x2a685)
                
                Stack trace of thread 2735:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2815:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007e9f05d24375 epoll_wait (libc.so.6 + 0x124375)
                #4  0x00007e9eef6c6c95 impl_pollfd_wait (libspa-support.so + 0x2cc95)
                #5  0x00007e9eef6a373b loop_iterate (libspa-support.so + 0x973b)
                #6  0x00007e9f07dc44c1 do_loop (libpipewire-0.3.so.0 + 0xc54c1)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2731:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007e9f05d16776 ppoll (libc.so.6 + 0x116776)
                #4  0x00007e9f05f042c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                #5  0x00007e9f05f04a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #6  0x00007e9f069155ed _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x5155ed)
                #7  0x00007e9f065ce4ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1ce4ab)
                #8  0x00007e9f066fedb5 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fedb5)
                #9  0x00007e9f0520ebc1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45bc1)
                #10 0x00007e9f067bd5e2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3bd5e2)
                #11 0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #12 0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2733:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007e9f05d161ce __poll (libc.so.6 + 0x1161ce)
                #4  0x00007e9f01764dfe _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1dfe)
                #5  0x00007e9f067bd5e2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3bd5e2)
                #6  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #7  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2814:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007e9f05d24375 epoll_wait (libc.so.6 + 0x124375)
                #4  0x00007e9eef6c6c95 impl_pollfd_wait (libspa-support.so + 0x2cc95)
                #5  0x00007e9eef6a373b loop_iterate (libspa-support.so + 0x973b)
                #6  0x00007e9f07dc44c1 do_loop (libpipewire-0.3.so.0 + 0xc54c1)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2734:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x00007e9f05d161ce __poll (libc.so.6 + 0x1161ce)
                #4  0x00007e9f01764dfe _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1dfe)
                #5  0x00007e9f067bd5e2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3bd5e2)
                #6  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #7  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2739:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2736:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2737:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2738:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2741:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 2740:
                #0  0x00007e9f05ca5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x00007e9f05c9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x00007e9f05c9988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                #3  0x00007e9f05c9c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                #4  0x00007e9ef4947ac9 cnd_wait (libgallium-26.1.5.so + 0x747ac9)
                #5  0x00007e9ef48fa79c util_queue_thread_func (libgallium-26.1.5.so + 0x6fa79c)
                #6  0x00007e9ef49479f8 impl_thrd_routine (libgallium-26.1.5.so + 0x7479f8)
                #7  0x00007e9f05c9ce53 start_thread (libc.so.6 + 0x9ce53)
                #8  0x00007e9f05d2407c __clone3 (libc.so.6 + 0x12407c)
                ELF object binary architecture: AMD x86-64


### Steps to reproduce

Have qpwgraph running in the background

### Expected behaviour

Randomly crashes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.7526.9f78f44a8794`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/wwdjmri72zjhiqs56s3ryssinh4hmhl3-nixos-26.05/nixos`


### Notify maintainers

@kanashimia @exi @Scrumplex @matthiasbeyer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552356
