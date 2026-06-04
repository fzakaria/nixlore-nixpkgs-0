From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage: Segmentation fault on startup
Date: Thu, 04 Jun 2026 10:05:03 +0000
Message-ID: <527107.c4621101263@nixpkgs.nixlore.dev>
In-Reply-To: <527107@nixpkgs.nixlore.dev>
References: <527107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527107#issuecomment-4621101263
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
           PID: [0;1;39m52861[0m (.skanpage-wrapp)
           UID: 1000 (elfener)
           GID: 1000 (elfener)
        Signal: 11 (SEGV)
     Timestamp: Thu 2026-06-04 11:59:21 CEST (2min 4s ago)
  Command Line: /run/current-system/sw/bin/skanpage
    Executable: [0;1;39m/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped[0m
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.skanpage@9854a71f408c43a09f4d0d17c726801d.service
          Unit: user@1000.service
     User Unit: app-org.kde.skanpage@9854a71f408c43a09f4d0d17c726801d.service
         Slice: user-1000.slice
     Owner UID: 1000 (elfener)
       Boot ID: 7f532412bbc244c2b2f9f0bb0fa675fe
    Machine ID: 063c905c96fe43cabdcb4c5b76ddb44a
      Hostname: lithium
       Storage: /var/lib/systemd/coredump/core.\x2eskanpage-wrapp.1000.7f532412bbc244c2b2f9f0bb0fa675fe.52861.1780567161000000.zst (present)[0m
  Size on Disk: 3.5M
       Message: Process 52861 (.skanpage-wrapp) of user 1000 dumped core.
                
                Module libv4lconvert.so.0 without build-id.
                Module libv4l2.so.0 without build-id.
                Module libv4l1.so.0 without build-id.
                Module libsane-v4l.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libcups.so.2 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libOpenEXRCore-3_4.so.33 without build-id.
                Module libIex-3_4.so.33 without build-id.
                Module libIlmThread-3_4.so.33 without build-id.
                Module libOpenEXR-3_4.so.33 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libyuv.so without build-id.
                Module libavif.so.16 without build-id.
                Module libjasper.so.7 without build-id.
                Module libatomic.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libnuma.so.1 without build-id.
                Module libaom.so.3 without build-id.
                Module libde265.so.0 without build-id.
                Module libx265.so.215 without build-id.
                Module libheif.so.1 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libjxl_cms.so.0.11 without build-id.
                Module libjxl_threads.so.0.11 without build-id.
                Module libjxl.so.0.11 without build-id.
                Module libraw.so.25 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libmng.so.2 without build-id.
                Module libqpdf.so without build-id.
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
                Module libXrender.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libduktape.so.207 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libunistring.so.5 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libffi.so.8 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libusb-1.0.so.0 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libxcb.so.1 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebp.so.7 without build-id.
                Module libgif.so.7 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libarchive.so.13 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libsane.so.1 without build-id.
                Module libtiff.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libleptonica.so.6 without build-id.
                Module libtesseract.so.5 without build-id.
                Stack trace of thread 52861:
                #0  0x00007eddf6c9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007eddf6c4265e raise (libc.so.6 + 0x4265e)
                #2  0x00007eddfb7e6a93 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x5a93)
                #3  0x00007eddf6c42790 __restore_rt (libc.so.6 + 0x42790)
                #4  0x00007eddfc07bd00 _ZN9KSaneCore6Option8setValueERK8QVariant (libKSaneCore6.so.1 + 0x22d00)
                #5  0x00007eddfc06e616 _ZN9KSaneCore9Interface13setOptionsMapERK4QMapI7QStringS2_E (libKSaneCore6.so.1 + 0x15616)
                #6  0x000055ee38f65f33 _ZN8Skanpage18loadScannerOptionsEv (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x47f33)
                #7  0x000055ee38f6670a _ZN8Skanpage19finishOpeningDeviceERK7QStringS2_S2_ (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x4870a)
                #8  0x000055ee38f6773c _ZN8Skanpage10openDeviceERK7QStringS2_S2_ (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x4973c)
                #9  0x000055ee38f6878a _ZN8SkanpageC2ERK7QStringRK4QUrlS5_P7QObject (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x4a78a)
                #10 0x000055ee38f3c478 main (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x1e478)
                #11 0x00007eddf6c2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #12 0x00007eddf6c2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #13 0x000055ee38f3c745 _start (/nix/store/pid0kjfpbiasjbzrccklc8rwr92kl8qb-skanpage-26.04.1/bin/.skanpage-wrapped + 0x1e745)
                
                Stack trace of thread 52862:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007eddf6d17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007eddf53ac308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007eddf53acadf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007eddf7912d0d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x512d0d)
                #7  0x00007eddf75c99ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c99ab)
                #8  0x00007eddf76fa375 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fa375)
                #9  0x00007eddf9cddbc1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45bc1)
                #10 0x00007eddf77b9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #11 0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52863:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007eddf77c1e7c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3c1e7c)
                #5  0x00007eddf566ee20 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1e20)
                #6  0x00007eddf77b9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52864:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007eddf6d1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007eddf566ee7e _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1e7e)
                #5  0x00007eddf77b9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #6  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52865:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52867:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52866:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52869:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52870:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52871:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52868:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007eddf6c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007edddcf46c09 cnd_wait (libgallium-26.1.1.so + 0x746c09)
                #5  0x00007edddcef98dc util_queue_thread_func (libgallium-26.1.1.so + 0x6f98dc)
                #6  0x00007edddcf46b38 impl_thrd_routine (libgallium-26.1.1.so + 0x746b38)
                #7  0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 52890:
                #0  0x00007eddf6ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007eddf6c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007eddf6c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007eddf6d17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007eddf53ac308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007eddf53acadf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007eddf7912d0d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x512d0d)
                #7  0x00007eddf75c99ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c99ab)
                #8  0x00007eddf76fa375 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fa375)
                #9  0x00007eddf77b9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #10 0x00007eddf6c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007eddf6d2563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64

```
