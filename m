From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crashes upon trying to access a samba shared folder
Date: Fri, 03 Oct 2025 11:46:00 +0000
Message-ID: <448208.c3365383103@nixpkgs.nixlore.dev>
In-Reply-To: <448208@nixpkgs.nixlore.dev>
References: <448208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448208#issuecomment-3365383103
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following:
```
           PID: 10885 (.dolphin-wrappe)
           UID: 1000 (<USER>)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Fri 2025-10-03 12:33:18 WEST (6min ago)
  Command Line: dolphin
    Executable: /nix/store/v1mxjx68zcsvcqh5q94nmhc7j2snvzsp-dolphin-25.08.1/bin/.dolphin-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole@7a1e73b45f224d909914ff42fd0d0c9d.service
          Unit: user@1000.service
     User Unit: app-org.kde.konsole@7a1e73b45f224d909914ff42fd0d0c9d.service
         Slice: user-1000.slice
     Owner UID: 1000 (<USER>)
       Boot ID: 022fc45547a64e088d81610c642eaf8c
    Machine ID: 986a664024e24c6b9dde15943545d693
      Hostname: LinBook
       Storage: /var/lib/systemd/coredump/core.\x2edolphin-wrappe.1000.022fc45547a64e088d81610c642eaf8c.10885.1759491198000000.zst (>
  Size on Disk: 5.8M
       Message: Process 10885 (.dolphin-wrappe) of user 1000 dumped core.
                
                Module libklassycommon6.so.6 without build-id.
                Module klassy6.so without build-id.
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
                Module libXrender.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libduktape.so.207 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libsndfile.so.1 without build-id.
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
                Module libpulsecommon-17.0.so without build-id.
                Module libffi.so.8 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libcap.so.2 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module liblzma.so.5 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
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
                Module libcanberra.so.0 without build-id.
                Module libpulse.so.0 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module liblmdb.so without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libpackagekitqt6.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Stack trace of thread 10885:
                #0  0x00007f4078a9caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                #1  0x00007f4078a4190e raise (libc.so.6 + 0x4190e)
                #2  0x00007f407c8d26f3 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x56f3)
                #3  0x00007f4078a419c0 __restore_rt (libc.so.6 + 0x419c0)
                #4  0x00007f407ca2f61a _ZN19KCoreDirListerCache16slotUpdateResultEP4KJob (libKF6KIOCore.so.6 + 0x15261a)
                #5  0x00007f40794257ee _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2257ee)
                #6  0x00007f407b581058 _ZN4KJob6resultEPS_NS_14QPrivateSignalE (libKF6CoreAddons.so.6 + 0x97058)
                #7  0x00007f407b582052 _ZN4KJob10emitResultEv (libKF6CoreAddons.so.6 + 0x98052)
                #8  0x00007f40794257ee _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2257ee)
                #9  0x00007f407ca5187e _ZN3KIO15WorkerInterface8dispatchEiRK10QByteArray (libKF6KIOCore.so.6 + 0x17487e)
                #10 0x00007f407ca4eaa7 _ZN3KIO15WorkerInterface8dispatchEv (libKF6KIOCore.so.6 + 0x171aa7)
                #11 0x00007f407ca4b325 _ZN3KIO6Worker8gotInputEv (libKF6KIOCore.so.6 + 0x16e325)
                #12 0x00007f40794257ee _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2257ee)
                #13 0x00007f407941694a _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x21694a)
                #14 0x00007f407a7a1c2d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a1c2d)
                #15 0x00007f40793b76f8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b76f8)
                #16 0x00007f40793bb5e8 _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core.so.6 + 0x1bb5e8)
                #17 0x00007f40796e64ff _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4e64ff)
                #18 0x00007f407702af2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f2d)
                #19 0x00007f407702d278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65278)
                #20 0x00007f407702db0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #21 0x00007f40796e5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #22 0x00007f40793c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #23 0x00007f40793c1501 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c1501)
                #24 0x000000000045bd4f main (/nix/store/v1mxjx68zcsvcqh5q94nmhc7j2snvzsp-dolphin-25.08.1/bin/.dolphin-wrapped + 0x5bd4f)
                #25 0x00007f4078a2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #26 0x00007f4078a2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #27 0x000000000045c605 _start (/nix/store/v1mxjx68zcsvcqh5q94nmhc7j2snvzsp-dolphin-25.08.1/bin/.dolphin-wrapped + 0x5c605)
                
                Stack trace of thread 10886:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f407702d368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f407702db0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f40796e5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f40793c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f40794ef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f407b361201 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x43201)
                #7  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #8  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #9  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10891:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10888:
                #0  0x00007f4078b1443d __poll (libc.so.6 + 0x11443d)
                #1  0x00007f4077f7205d _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9005d)
                #2  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #3  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #4  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10887:
                #0  0x00007f4078b1443d __poll (libc.so.6 + 0x11443d)
                #1  0x00007f4077f7205d _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9005d)
                #2  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #3  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #4  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10902:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10890:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10889:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10893:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10894:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10912:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f40795948f9 _Z12qt_safe_pollP6pollfdm14QDeadlineTimer (libQt6Core.so.6 + 0x3948f9)
                #2  0x00007f407b179442 _ZNK26QNativeSocketEnginePrivate12nativeSelectE14QDeadlineTimerbbPbS1_ (libQt6Network.so.6 + 0x179442)
                #3  0x00007f407b0e8fc9 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bb14QDeadlineTimerS0_ (libQt6Network.so.6 + 0xe8fc9)
                #4  0x00007f407b0e43c4 _ZN15QAbstractSocket16waitForReadyReadEi (libQt6Network.so.6 + 0xe43c4)
                #5  0x00007f407c92f39a _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF6KIOCore.so.6 + 0x5239a)
                #6  0x00007f407c98f1b1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF6KIOCore.so.6 + 0xb21b1)
                #7  0x00007f407ca5c082 _ZN3KIO12WorkerThread3runEv (libKF6KIOCore.so.6 + 0x17f082)
                #8  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #9  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10905:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f407702d368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f407702db0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f40796e5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f40793c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f40794ef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #7  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #8  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10920:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f40795948f9 _Z12qt_safe_pollP6pollfdm14QDeadlineTimer (libQt6Core.so.6 + 0x3948f9)
                #2  0x00007f407b179442 _ZNK26QNativeSocketEnginePrivate12nativeSelectE14QDeadlineTimerbbPbS1_ (libQt6Network.so.6 + 0x179442)
                #3  0x00007f407b0e8fc9 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bb14QDeadlineTimerS0_ (libQt6Network.so.6 + 0xe8fc9)
                #4  0x00007f407b0e43c4 _ZN15QAbstractSocket16waitForReadyReadEi (libQt6Network.so.6 + 0xe43c4)
                #5  0x00007f407c92f39a _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF6KIOCore.so.6 + 0x5239a)
                #6  0x00007f407c98f1b1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF6KIOCore.so.6 + 0xb21b1)
                #7  0x00007f407ca5c082 _ZN3KIO12WorkerThread3runEv (libKF6KIOCore.so.6 + 0x17f082)
                #8  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #9  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10892:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10895:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f4061241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
                #3  0x00007f4061209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
                #4  0x00007f4061241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10914:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f40795948f9 _Z12qt_safe_pollP6pollfdm14QDeadlineTimer (libQt6Core.so.6 + 0x3948f9)
                #2  0x00007f407b179442 _ZNK26QNativeSocketEnginePrivate12nativeSelectE14QDeadlineTimerbbPbS1_ (libQt6Network.so.6 + 0x179442)
                #3  0x00007f407b0e8fc9 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bb14QDeadlineTimerS0_ (libQt6Network.so.6 + 0xe8fc9)
                #4  0x00007f407b0e43c4 _ZN15QAbstractSocket16waitForReadyReadEi (libQt6Network.so.6 + 0xe43c4)
                #5  0x00007f407c92f39a _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF6KIOCore.so.6 + 0x5239a)
                #6  0x00007f407c98f1b1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF6KIOCore.so.6 + 0xb21b1)
                #7  0x00007f407ca5c082 _ZN3KIO12WorkerThread3runEv (libKF6KIOCore.so.6 + 0x17f082)
                #8  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #9  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10913:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f40795948f9 _Z12qt_safe_pollP6pollfdm14QDeadlineTimer (libQt6Core.so.6 + 0x3948f9)
                #2  0x00007f407b179442 _ZNK26QNativeSocketEnginePrivate12nativeSelectE14QDeadlineTimerbbPbS1_ (libQt6Network.so.6 + 0x179442)
                #3  0x00007f407b0e8fc9 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bb14QDeadlineTimerS0_ (libQt6Network.so.6 + 0xe8fc9)
                #4  0x00007f407b0e43c4 _ZN15QAbstractSocket16waitForReadyReadEi (libQt6Network.so.6 + 0xe43c4)
                #5  0x00007f407c92f39a _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF6KIOCore.so.6 + 0x5239a)
                #6  0x00007f407c98f1b1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF6KIOCore.so.6 + 0xb21b1)
                #7  0x00007f407ca5c082 _ZN3KIO12WorkerThread3runEv (libKF6KIOCore.so.6 + 0x17f082)
                #8  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #9  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10904:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10906:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10917:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10916:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10918:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10919:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631_ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10921:
                #0  0x00007f4078b14a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f40795948f9 _Z12qt_safe_pollP6pollfdm14QDeadlineTimer (libQt6Core.so.6 + 0x3948f9)
                #2  0x00007f407b179442 _ZNK26QNativeSocketEnginePrivate12nativeSelectE14QDeadlineTimerbbPbS1_ (libQt6Network.so.6 + 0x179442)
                #3  0x00007f407b0e8fc9 _ZN19QNativeSocketEngine18waitForReadOrWriteEPbS0_bb14QDeadlineTimerS0_ (libQt6Network.so.6 + 0xe8fc9)
                #4  0x00007f407b0e43c4 _ZN15QAbstractSocket16waitForReadyReadEi (libQt6Network.so.6 + 0xe43c4)
                #5  0x00007f407c92f39a _ZN3KIO17ConnectionBackend19waitForIncomingTaskEi (libKF6KIOCore.so.6 + 0x5239a)
                #6  0x00007f407c98f1b1 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF6KIOCore.so.6 + 0xb21b1)
                #7  0x00007f407ca5c082 _ZN3KIO12WorkerThread3runEv (libKF6KIOCore.so.6 + 0x17f082)
                #8  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #9  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 10903:
                #0  0x00007f4078a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4078a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f40795a6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f40795a30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f4079598099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f4078a9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4078b22d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64
```
