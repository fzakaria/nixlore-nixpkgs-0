From: "igoutta" <igoutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustdesk: Screen share not working.
Date: Mon, 15 Jun 2026 07:01:54 +0000
Message-ID: <531906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531906
X-GitHub-Login: igoutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

"Failed to get capturer display info" from a remote rustdesk instance.

### Steps to reproduce

1. Open rustdesk. 
2. Copy the ID in other remote rustdesk instance.
3. Attemp to enter.
4. Accept the rustdesk visitor locally.
5. Get crash.

### Expected behaviour

Have a regular shared screen.

### Screenshots

_No response_

### Relevant log output

```console
PID: 7534 (rustdesk)
           UID: 1000 (ga)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2026-06-15 01:54:08 -05 (7s ago)
  Command Line: /nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk --cm
    Executable: /nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-rustdesk@b65e04ca61a744169eda11637f6f74ad.service
          Unit: user@1000.service
     User Unit: app-rustdesk@b65e04ca61a744169eda11637f6f74ad.service
         Slice: user-1000.slice
     Owner UID: 1000 (ga)
       Boot ID: b7925df5295a47778cf841cdfaddaa7b
    Machine ID: 19942f17da644021ba6e033b6bcf48ce
      Hostname: tuf
       Storage: /var/lib/systemd/coredump/core.rustdesk.1000.b7925df5295a47778cf841cdfaddaa7b.7534.1781506448000000.zst (present)
  Size on Disk: 3.5M
       Message: Process 7534 (rustdesk) of user 1000 dumped core.
                
                Module /nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk without build-id.
                Module [dso] without build-id.
                Module /nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk without build-id.
                Module libdconfsettings.so without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libcap-ng.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libthai.so.0 without build-id.
                Module libaudit.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libunwind.so.8 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpng16.so.16 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libffi.so.8 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpam.so.0 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libyuv.so without build-id.
                Module libaom.so.3 without build-id.
                Module libvpx.so.12 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libopus.so.0 without build-id.
                Module libXtst.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpulse-simple.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libX11.so.6 without build-id.
                Stack trace of thread 7534:
                #0  0x00007a049769fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007a049764265e raise (libc.so.6 + 0x4265e)
                #2  0x00007a0497629350 abort (libc.so.6 + 0x29350)
                #3  0x00005898dd31272a _RNvNtNtNtCsjk69aaednnH_3std3sys3pal4unix14abort_internal (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x39e72a)
                #4  0x00005898dd317479 _RNvNtCsjk69aaednnH_3std7process5abort (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x3a3479)
                #5  0x00005898dd3127e9 _RNvCsiD4PkyReZVB_7___rustc12___rust_abort (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x39e7e9)
                #6  0x00005898dd2f7b19 _RNvCsiD4PkyReZVB_7___rustc18___rust_start_panic (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x383b19)
                #7  0x00005898dd312789 _RNvCsiD4PkyReZVB_7___rustc10rust_panic (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x39e789)
                #8  0x00005898dddff03f _RNvNtCsjk69aaednnH_3std9panicking15panic_with_hook (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe8b03f)
                #9  0x00005898dddffa77 _RNCNvNtCsjk69aaednnH_3std9panicking13panic_handler0B5_ (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe8ba77)
                #10 0x00005898dddffa29 _RINvNtNtCsjk69aaednnH_3std3sys9backtrace26___rust_end_short_backtraceNCNvNtB6_9panicking13panic_handler0zEB6_ (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe8ba29)
                #11 0x00005898dddffefc _RNvCsiD4PkyReZVB_7___rustc17rust_begin_unwind (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe8befc)
                #12 0x00005898dd2b14db _RNvNtCs4uthzyWeO2a_4core9panicking9panic_fmt (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x33d4db)
                #13 0x00005898dd31275e _RNvNtNtCsjk69aaednnH_3std6thread5local18panic_access_error (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x39e75e)
                #14 0x00005898dd3b8662 _ZN6chrono6offset5local5inner6offset17h97e10300278608d1E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x444662)
                #15 0x00005898dd3c5725 _ZN6chrono6offset5local5Local3now17he30d3eeff773f63dE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x451725)
                #16 0x00005898dd4309b3 _ZN12flexi_logger12deferred_now11DeferredNow6format17hda3c4e03b1f77ce1E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4bc9b3)
                #17 0x00005898dd44040c _ZN12flexi_logger7formats10opt_format17hb9b345f49bd31237E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4cc40c)
                #18 0x00005898dd443144 _ZN12flexi_logger14primary_writer13PrimaryWriter5write17ha853400ef3cf6752E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4cf144)
                #19 0x00005898dd441577 _ZN68_$LT$flexi_logger..flexi_logger..FlexiLogger$u20$as$u20$log..Log$GT$3log17hecb7b5c552b6eacaE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4cd577)
                #20 0x00005898ddb52a6f _ZN3log13__private_api8log_impl17hfb70ae7dffed7d7eE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xbdea6f)
                #21 0x00005898dd5ccf29 _ZN10hbb_common8platform24breakdown_signal_handler17h42eccd09e6482891E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x658f29)
                #22 0x00007a0497642790 __restore_rt (libc.so.6 + 0x42790)
                #23 0x00007a048ba58ede n/a (libsciter-gtk.so + 0x458ede)
                #24 0x00007a048bb492e7 n/a (libsciter-gtk.so + 0x5492e7)
                #25 0x00007a048bb41274 n/a (libsciter-gtk.so + 0x541274)
                #26 0x00007a048bb46894 _ZN3gtk11application16clear_font_cacheEv (libsciter-gtk.so + 0x546894)
                #27 0x00007a048b92f594 n/a (libsciter-gtk.so + 0x32f594)
                #28 0x00007a048ba7a8c2 n/a (libsciter-gtk.so + 0x47a8c2)
                #29 0x00007a048ba7f037 n/a (libsciter-gtk.so + 0x47f037)
                #30 0x00007a048bb364d2 n/a (libsciter-gtk.so + 0x5364d2)
                #31 0x00007a048ba7f037 n/a (libsciter-gtk.so + 0x47f037)
                #32 0x00007a048bc25670 n/a (libsciter-gtk.so + 0x625670)
                #33 0x00007a048bc707c6 n/a (libsciter-gtk.so + 0x6707c6)
                #34 0x00007a048bc27794 n/a (libsciter-gtk.so + 0x627794)
                #35 0x00007a04976450d1 __run_exit_handlers (libc.so.6 + 0x450d1)
                #36 0x00007a04976451ae exit (libc.so.6 + 0x451ae)
                #37 0x00007a049762b28c __libc_start_call_main (libc.so.6 + 0x2b28c)
                #38 0x00007a049762b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #39 0x00005898dd3357d5 _start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x3c17d5)
                
                Stack trace of thread 7543:
                #0  0x00007a04976a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a049769a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a049769a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a0497717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a0497a23308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a0497a23adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007a0497a23b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7548:
                #0  0x00007a04976a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a049769a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a049769a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a0497725935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00005898ddf151c5 _ZN5tokio7runtime2io6driver6Driver4turn17h1724f6442b37c3e1E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa11c5)
                #5  0x00005898ddf15e22 _ZN5tokio7runtime6driver7IoStack4park17h57b61e0f63786f01E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa1e22)
                #6  0x00005898ddf1589b _ZN5tokio7runtime4time6Driver13park_internal17h0782b383920baf5aE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa189b)
                #7  0x00005898ddf18113 _ZN5tokio7runtime9scheduler14current_thread7Context4park17h6f6a695523a6f245E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa4113)
                #8  0x00005898dd906b8b _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hc574b74a5b1f6f9dE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x992b8b)
                #9  0x00005898dd905a98 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf661ead72a53617fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x991a98)
                #10 0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #11 0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7544:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a0497a5797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007a04979e706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007a04979e7739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007a0497a5829f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7553:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7552:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7551:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7555:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7556:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7559:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7546:
                #0  0x00007a04976a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a049769a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a049769a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a0497717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a0497a23308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a0497a23adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007a049445e86d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7560:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7549:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd42e9e6 _ZN3std4sync4mpmc4list16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h02c90ec6154ac188E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4ba9e6)
                #2  0x00005898dd42d4fe _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h10523db28c37f8c9E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4b94fe)
                #3  0x00005898dd42d167 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hab4c1e386e78470fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x4b9167)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7557:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7545:
                #0  0x00007a04976a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a049769a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a049769a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a0497717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007a0497a23308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007a0497a23d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007a0495f43a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7563:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7558:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7550:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7542:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a0497a57457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007a04979e70ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007a0497a57ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7561:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7554:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7541:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007a0497a57457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007a04979e70ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007a04979e75a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x00007a049708d9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x00007a0497a57c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7540:
                #0  0x00007a04976a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007a049769a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007a049769a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007a0497725935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00005898ddf151c5 _ZN5tokio7runtime2io6driver6Driver4turn17h1724f6442b37c3e1E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa11c5)
                #5  0x00005898ddf15b5c _ZN5tokio7runtime4time6Driver13park_internal17h0782b383920baf5aE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa1b5c)
                #6  0x00005898ddf18113 _ZN5tokio7runtime9scheduler14current_thread7Context4park17h6f6a695523a6f245E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xfa4113)
                #7  0x00005898dd947e2b _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h6be135fb1aef9449E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x9d3e2b)
                #8  0x00005898dd946cfc _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd288afb17a808b21E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x9d2cfc)
                #9  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #10 0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #11 0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7562:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7565:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 7564:
                #0  0x00007a049772320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005898dd301438 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hac311fed4fcb2cd6E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0x38d438)
                #2  0x00005898ddbf0112 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hde3f3b87a8411f8fE (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7c112)
                #3  0x00005898ddbefd08 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0cb108fdd1906233E (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xc7bd08)
                #4  0x00005898dde069fe _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/hwkvvv0p012ydji1n04316y13334nr2i-rustdesk-1.4.7/lib/rustdesk/rustdesk + 0xe929fe)
                #5  0x00007a049769dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007a049772563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-cachyos, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05, nixpkgs"`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531906
