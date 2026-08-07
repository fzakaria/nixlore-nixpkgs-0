From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: systematic crash on unlock session
Date: Fri, 07 Aug 2026 14:51:07 +0000
Message-ID: <550198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550198
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Librewolf crashes everytime I come back from a locked session.

### Steps to reproduce

* Run Librewolf
* Let the computer lock by himself
* Unlock the session
* Notice Librewolf crashing

### Expected behaviour

Librewolf should still be usable and not crashing after unlocking the session

### Screenshots

_No response_

### Relevant log output

```console
PID: 5824 (.librewolf-wrap)
           TID: 5824 (.librewolf-wrap)
           UID: 1000 (murazaki)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SI_TKILL
     Timestamp: Fri 2026-08-07 16:36:34 CEST (18s ago)
  Command Line: /home/murazaki/.nix-profile/bin/librewolf --name librewolf http://thegig.guide/gamescom
    Executable: /nix/store/yn6160q30ywxl3p06v698sy2w6rkq3pi-librewolf-152.0.4-1/lib/librewolf/librewolf
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-thunderbird@autostart.service
          Unit: user@1000.service
     User Unit: app-thunderbird@autostart.service
         Slice: user-1000.slice
     Owner UID: 1000 (murazaki)
       Boot ID: d0372d5c622349e38815433c2e8183c9
    Machine ID: c145aa9c0c7e4c0dac3cb5eaba751299
      Hostname: Ifrit
       Storage: /var/lib/systemd/coredump/core.\x2elibrewolf-wrap.1000.d0372d5c622349e38815433c2e8183c9.5824.1786113394000000.zst (present)
  Size on Disk: 235.2M
       Message: Process 5824 (.librewolf-wrap) of user 1000 dumped core.
                
                Module libspeechd.so.2 without build-id.
                Module libcanberra-pulse.so without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libnssckbi.so without build-id.
                Module libfreeblpriv3.so without build-id.
                Module libsoftokn3.so without build-id.
                Module libdav1d.so.7 without build-id.
                Module librsvg-2.so.2 without build-id.
                Module libpixbufloader_svg.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libnvidia-egl-xlib.so.1 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libnvidia-egl-xcb.so.1 without build-id.
                Module libnvidia-egl-gbm.so.1 without build-id.
                Module libnvidia-egl-wayland.so.1 without build-id.
                Module libnvidia-egl-wayland2.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGL.so without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libEGL.so without build-id.
                Module libdrm.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpulse.so.0 without build-id.
                Module libdconfsettings.so without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libvpx.so.12 without build-id.
                Module libevent-2.1.so.7 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebp.so.7 without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libsmime3.so without build-id.
                Module libssl3.so without build-id.
                Module libasound.so.2 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libnspr4.so without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Stack trace of thread 5824:
                #0  0x00007a190bc9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007a190bc4265e raise (libc.so.6 + 0x4265e)
                #2  0x00007a18fe5a5551 _ZN13nsProfileLock18FatalSignalHandlerEiP9siginfo_tPv (libxul.so + 0x87a5551)
                #3  0x00007a18fe9d7267 _ZL15WasmTrapHandleriP9siginfo_tPv (libxul.so + 0x8bd7267)
                #4  0x00007a190bc42790 __restore_rt (libc.so.6 + 0x42790)
                #5  0x00007a1901678f20 wl_argument_from_va_list (libwayland-client.so.0 + 0xaf20)
                #6  0x00007a19016772f8 wl_proxy_marshal_flags (libwayland-client.so.0 + 0x92f8)
                #7  0x00007a18fdf96cb7 _ZN7mozilla6widgetL23global_registry_removerEPvP11wl_registryj (libxul.so + 0x8196cb7)
                #8  0x00007a190158a052 ffi_call_unix64 (libffi.so.8 + 0xa052)
                #9  0x00007a190158875c ffi_call_int (libffi.so.8 + 0x875c)
                #10 0x00007a19015892ae ffi_call (libffi.so.8 + 0x92ae)
                #11 0x00007a1901679b4c wl_closure_invoke (libwayland-client.so.0 + 0xbb4c)
                #12 0x00007a190167510c dispatch_event (libwayland-client.so.0 + 0x710c)
                #13 0x00007a19016764bb wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x84bb)
                #14 0x00007a1902168e1c _gdk_wayland_display_queue_events (libgdk-3.so.0 + 0x7ce1c)
                #15 0x00007a1902129ff3 gdk_display_get_event (libgdk-3.so.0 + 0x3dff3)
                #16 0x00007a1902168a9a gdk_event_source_dispatch (libgdk-3.so.0 + 0x7ca9a)
                #17 0x00007a1901fecc4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #18 0x00007a1901ff0218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                #19 0x00007a1901ff0adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #20 0x00007a18f97717d8 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39717d8)
                #21 0x00007a18f977116b _ZN7mozilla3ipc11MessagePump3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x397116b)
                #22 0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #23 0x00007a18fb2d1d26 _ZN14nsBaseAppShell3RunEv (libxul.so + 0x54d1d26)
                #24 0x00007a18fb2d1bbc _ZN10nsAppShell3RunEv (libxul.so + 0x54d1bbc)
                #25 0x00007a18fb5f1c01 _ZN12nsAppStartup3RunEv (libxul.so + 0x57f1c01)
                #26 0x00007a18fb2b0c72 _ZN7XREMain11XRE_mainRunEv (libxul.so + 0x54b0c72)
                #27 0x00007a18fb5f2d93 _ZN7XREMain8XRE_mainEiPPcRKN7mozilla15BootstrapConfigE (libxul.so + 0x57f2d93)
                #28 0x00007a18fb5ee993 _Z8XRE_mainiPPcRKN7mozilla15BootstrapConfigE (libxul.so + 0x57ee993)
                #29 0x00005fae4c0dcf92 main (librewolf + 0x49f92)
                #30 0x00007a190bc2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #31 0x00007a190bc2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #32 0x00005fae4c0e39a5 _start (librewolf + 0x509a5)
                
                Stack trace of thread 5828:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd17d7e read (libc.so.6 + 0x117d7e)
                #4  0x00007a18faf37b2f _ZL29AsyncSignalControlThreadEntryPv (libxul.so + 0x5137b2f)
                #5  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5909:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa336895 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x4536895)
                #2  0x00007a18fa02e629 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h05c2c4614cf7194aE (libxul.so + 0x422e629)
                #3  0x00007a18faf56e96 _ZN10rayon_core8registry13ThreadBuilder3run17h8f43202177338bd0E (libxul.so + 0x5156e96)
                #4  0x00007a18faf56d17 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hd1b9509993e83d4bE (libxul.so + 0x5156d17)
                #5  0x00007a18faf56942 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha532634ecc3e749eE (libxul.so + 0x5156942)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5842:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5910:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa336895 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x4536895)
                #2  0x00007a18fa02e629 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h05c2c4614cf7194aE (libxul.so + 0x422e629)
                #3  0x00007a18faf56e96 _ZN10rayon_core8registry13ThreadBuilder3run17h8f43202177338bd0E (libxul.so + 0x5156e96)
                #4  0x00007a18faf56d17 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hd1b9509993e83d4bE (libxul.so + 0x5156d17)
                #5  0x00007a18faf56942 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha532634ecc3e749eE (libxul.so + 0x5156942)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5866:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f977c124 _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x397c124)
                #6  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5838:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd25935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007a19008748a5 epoll_dispatch (libevent-2.1.so.7 + 0x2e8a5)
                #5  0x00007a190086a5f8 event_base_loop (libevent-2.1.so.7 + 0x245f8)
                #6  0x00007a18f9e8d258 _ZN4base19MessagePumpLibevent3RunEPNS_11MessagePump8DelegateE (libxul.so + 0x408d258)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf398d5 _ZN4base6Thread10ThreadMainEv (libxul.so + 0x51398d5)
                #9  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5839:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00005fae4c115659 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (librewolf + 0x82659)
                #5  0x00007a18fa26e07f _ZN11TimerThread3RunEv (libxul.so + 0x446e07f)
                #6  0x00007a18f9772770 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x3972770)
                #7  0x00007a18f9770be1 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970be1)
                #8  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #9  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #10 0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #11 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5834:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007a18fdf98a02 _ZN12WaylandProxy15PollConnectionsEv (libxul.so + 0x8198a02)
                #5  0x00007a18fdf98d14 _ZN12WaylandProxy3RunEv (libxul.so + 0x8198d14)
                #6  0x00007a18fdf98e60 _ZN12WaylandProxy14RunProxyThreadEPS_ (libxul.so + 0x8198e60)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5974:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd25935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007a18fb4e5169 _ZN3mio4poll4Poll4poll17hf3f1f1d7735b03fcE (libxul.so + 0x56e5169)
                #5  0x00007a18fb4e37fd _ZN9audioipc27ipccore9EventLoop4poll17h3ae5439ceb9ac735E (libxul.so + 0x56e37fd)
                #6  0x00007a18faf5632c _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h920121cb7f3c959fE (libxul.so + 0x515632c)
                #7  0x00007a18faf5621d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he025bdc67763e7a0E (libxul.so + 0x515621d)
                #8  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #9  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 6057:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd27561 recvmsg (libc.so.6 + 0x127561)
                #4  0x00007a18fb44a800 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x564a800)
                #5  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5899:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5836:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa023bae _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h160940874776bdffE (libxul.so + 0x4223bae)
                #3  0x00007a18faf56594 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5dcb28cfe37da44cE (libxul.so + 0x5156594)
                #4  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #5  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5832:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a1901ff0308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a1901ff0d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007a1901d43a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x00007a1902024c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5937:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf8955d _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4c0b41eda2de21cdE (libxul.so + 0x518955d)
                #5  0x00007a18faf567e2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5807de7172881f1eE (libxul.so + 0x51567e2)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5841:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007a190c2c7e05 _pr_poll_with_poll (libnspr4.so + 0x29e05)
                #5  0x00007a18fa46cf7d _ZN7mozilla3net24nsSocketTransportService3RunEv (libxul.so + 0x466cf7d)
                #6  0x00007a18fa46c98a _ZThn32_N7mozilla3net24nsSocketTransportService3RunEv (libxul.so + 0x466c98a)
                #7  0x00007a18f9772770 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x3972770)
                #8  0x00007a18f9770be1 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970be1)
                #9  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #10 0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #11 0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #12 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #13 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 19648:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf8955d _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4c0b41eda2de21cdE (libxul.so + 0x518955d)
                #5  0x00007a18faf567e2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5807de7172881f1eE (libxul.so + 0x51567e2)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7090:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd25935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007a18fb4e5169 _ZN3mio4poll4Poll4poll17hf3f1f1d7735b03fcE (libxul.so + 0x56e5169)
                #5  0x00007a18fb4e37fd _ZN9audioipc27ipccore9EventLoop4poll17h3ae5439ceb9ac735E (libxul.so + 0x56e37fd)
                #6  0x00007a18fb4e2e3a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4a15ef7a2abbff07E (libxul.so + 0x56e2e3a)
                #7  0x00007a18fb4e2d3d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h880da898f5d62d90E (libxul.so + 0x56e2d3d)
                #8  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #9  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 166643:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00005fae4c115659 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (librewolf + 0x82659)
                #5  0x00007a18f977e6ee _ZN12nsThreadPool3RunEv (libxul.so + 0x397e6ee)
                #6  0x00007a18f9772770 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x3972770)
                #7  0x00007a18f9770be1 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970be1)
                #8  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #9  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #10 0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #11 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5914:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 139996:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd27561 recvmsg (libc.so.6 + 0x127561)
                #4  0x00007a18fb44a800 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x564a800)
                #5  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 126339:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf8955d _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4c0b41eda2de21cdE (libxul.so + 0x518955d)
                #5  0x00007a18faf567e2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5807de7172881f1eE (libxul.so + 0x51567e2)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 128355:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf8955d _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4c0b41eda2de21cdE (libxul.so + 0x518955d)
                #5  0x00007a18faf567e2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5807de7172881f1eE (libxul.so + 0x51567e2)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5898:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007a18f9e8be07 _ZN4base13WaitableEvent9TimedWaitERKNS_9TimeDeltaE (libxul.so + 0x408be07)
                #5  0x00007a18f9e8c4c8 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (libxul.so + 0x408c4c8)
                #6  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #7  0x00007a18faf398d5 _ZN4base6Thread10ThreadMainEv (libxul.so + 0x51398d5)
                #8  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #9  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 6074:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 6071:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd27561 recvmsg (libc.so.6 + 0x127561)
                #4  0x00007a18fb44a800 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x564a800)
                #5  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5936:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf89ccd _ZN9webrender20scene_builder_thread18SceneBuilderThread3run17he383a09b095156a8E (libxul.so + 0x5189ccd)
                #5  0x00007a18faf95e4e _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hcea790ea18493454E (libxul.so + 0x5195e4e)
                #6  0x00007a18faf568b2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbed9a06e679b1308E (libxul.so + 0x51568b2)
                #7  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5938:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02bea7 _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h0a91ff007d42b33bE (libxul.so + 0x422bea7)
                #3  0x00007a18fa02aff6 _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17h613bb3285cc476f3E (libxul.so + 0x422aff6)
                #4  0x00007a18fa033042 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h61c7dd585564455fE (libxul.so + 0x4233042)
                #5  0x00007a18faf56762 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he80278cff023bfcbE (libxul.so + 0x5156762)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5855:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007a190c2c5b2d pt_TimedWait (libnspr4.so + 0x27b2d)
                #5  0x00007a190c2c6078 PR_WaitCondVar (libnspr4.so + 0x28078)
                #6  0x00007a18fa46febf _ZL12WatchdogMainPv (libxul.so + 0x466febf)
                #7  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5913:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 139977:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd27561 recvmsg (libc.so.6 + 0x127561)
                #4  0x00007a18fb44a800 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x564a800)
                #5  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5829:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a1902024457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007a1901fb40ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007a1902024ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x00007a1902024c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5847:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa336895 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x4536895)
                #2  0x00007a18fa02e629 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h05c2c4614cf7194aE (libxul.so + 0x422e629)
                #3  0x00007a18faf56e96 _ZN10rayon_core8registry13ThreadBuilder3run17h8f43202177338bd0E (libxul.so + 0x5156e96)
                #4  0x00007a18faf56cfe _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0a1c675185846c44E (libxul.so + 0x5156cfe)
                #5  0x00007a18faf56b10 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hc303b8da21ba7dc1E (libxul.so + 0x5156b10)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5941:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007a18d497ecb7 n/a (libnvidia-eglcore.so.610.43.03 + 0x97ecb7)
                #5  0x00007a18d497d11a n/a (libnvidia-eglcore.so.610.43.03 + 0x97d11a)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5864:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f977c124 _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x397c124)
                #6  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 128356:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02bea7 _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h0a91ff007d42b33bE (libxul.so + 0x422bea7)
                #3  0x00007a18fa02aff6 _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17h613bb3285cc476f3E (libxul.so + 0x422aff6)
                #4  0x00007a18fa033042 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h61c7dd585564455fE (libxul.so + 0x4233042)
                #5  0x00007a18faf56762 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he80278cff023bfcbE (libxul.so + 0x5156762)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 19647:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf89ccd _ZN9webrender20scene_builder_thread18SceneBuilderThread3run17he383a09b095156a8E (libxul.so + 0x5189ccd)
                #5  0x00007a18faf95e4e _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hcea790ea18493454E (libxul.so + 0x5195e4e)
                #6  0x00007a18faf568b2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbed9a06e679b1308E (libxul.so + 0x51568b2)
                #7  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5904:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa336895 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x4536895)
                #2  0x00007a18fa02e629 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h05c2c4614cf7194aE (libxul.so + 0x422e629)
                #3  0x00007a18faf56e96 _ZN10rayon_core8registry13ThreadBuilder3run17h8f43202177338bd0E (libxul.so + 0x5156e96)
                #4  0x00007a18faf56d17 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hd1b9509993e83d4bE (libxul.so + 0x5156d17)
                #5  0x00007a18faf56942 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha532634ecc3e749eE (libxul.so + 0x5156942)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5927:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 19649:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02bea7 _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h0a91ff007d42b33bE (libxul.so + 0x422bea7)
                #3  0x00007a18fa02aff6 _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17h613bb3285cc476f3E (libxul.so + 0x422aff6)
                #4  0x00007a18fa033042 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h61c7dd585564455fE (libxul.so + 0x4233042)
                #5  0x00007a18faf56762 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he80278cff023bfcbE (libxul.so + 0x5156762)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5859:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f977c124 _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x397c124)
                #6  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5835:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a1901ff0308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a1901ff0adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007a190083286d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007a1902024c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5928:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5833:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a1902024457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007a1901fb40ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007a1901fb45a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x00007a190be4f9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x00007a1902024c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7114:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5920:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd27561 recvmsg (libc.so.6 + 0x127561)
                #4  0x00007a18fb44a800 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x564a800)
                #5  0x00007a18fbe2c467 _ZL10ThreadFuncPv (libxul.so + 0x602c467)
                #6  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5830:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a1901ff0308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a1901ff0adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007a1901ff0b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x00007a1902024c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5840:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a190bd1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007a18fa478046 _ZN7mozilla3net14NetlinkService3RunEv (libxul.so + 0x4678046)
                #5  0x00007a18f9772770 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x3972770)
                #6  0x00007a18f9770be1 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970be1)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5845:
                #0  0x00007a190bca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a190bc9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a190bc9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007a190bc9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00005fae4c115526 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x82526)
                #5  0x00007a18f97720c1 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x39720c1)
                #6  0x00007a18f9770cac _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x3970cac)
                #7  0x00007a18faf3ad1d _ZN11MessageLoop3RunEv (libxul.so + 0x513ad1d)
                #8  0x00007a18faf3a835 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x513a835)
                #9  0x00007a190c2cd24f _pt_root (libnspr4.so + 0x2f24f)
                #10 0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 126338:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa0235d7 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (libxul.so + 0x42235d7)
                #2  0x00007a18fa02d12e _ZN17crossbeam_channel7flavors4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h71df40f0df540a12E (libxul.so + 0x422d12e)
                #3  0x00007a18fa02c2be _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17he34d6ee941335824E (libxul.so + 0x422c2be)
                #4  0x00007a18faf89ccd _ZN9webrender20scene_builder_thread18SceneBuilderThread3run17he383a09b095156a8E (libxul.so + 0x5189ccd)
                #5  0x00007a18faf95e4e _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hcea790ea18493454E (libxul.so + 0x5195e4e)
                #6  0x00007a18faf568b2 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbed9a06e679b1308E (libxul.so + 0x51568b2)
                #7  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #8  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 5846:
                #0  0x00007a190bd2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a18fa336895 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x4536895)
                #2  0x00007a18fa02e629 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h05c2c4614cf7194aE (libxul.so + 0x422e629)
                #3  0x00007a18faf56e96 _ZN10rayon_core8registry13ThreadBuilder3run17h8f43202177338bd0E (libxul.so + 0x5156e96)
                #4  0x00007a18faf56cfe _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0a1c675185846c44E (libxul.so + 0x5156cfe)
                #5  0x00007a18faf56b10 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hc303b8da21ba7dc1E (libxul.so + 0x5156b10)
                #6  0x00007a18fb86be54 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5a6be54)
                #7  0x00007a190bc9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007a190bd2563c __clone3 (libc.so.6 + 0x12563c)
                
... (log too long but repeating itself on threads waiting)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260804.e72e4f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/murazaki/.config/nix/nix.conf:/nix/store/fp16fy7f0wig3hzvasfn1wy548im8kq7-plasma-workspace-6.7.3/etc/xdg/nix/nix.conf:/nix/store/mdjd1c24dfb85hxhldzwx7zid3421m7p-kglobalacceld-6.7.3/etc/xdg/nix/nix.conf:/nix/store/rcdyzhqldppmx2vnzdc1zkdwpbybwpmw-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/murazaki/.config/kdedefaults/nix/nix.conf:/home/murazaki/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/murazaki/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/murazaki/.nix-profile/etc/xdg/nix/nix.conf:/home/murazaki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/murazaki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/murazaki/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fsci1i1dy3zz1syfwl6ljpwxhjkfwxny-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`


### Notify maintainers

@azahi
@DominicWrege
@fpletz
@Hythera
@mBornand
@thbemme
@wolfgangwalther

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550198
