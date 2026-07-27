From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk: Screen share not working.
Date: Mon, 27 Jul 2026 18:07:01 +0000
Message-ID: <531906.c5094996311@nixpkgs.nixlore.dev>
In-Reply-To: <531906@nixpkgs.nixlore.dev>
References: <531906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531906#issuecomment-5094996311
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here, KDE Plasma wayland

```
           PID: 23412 (rustdesk)
           TID: 23412 (rustdesk)
           UID: 1002 (user)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2026-07-27 20:05:01 CEST (6s ago)
  Command Line: /nix/store/g33aqqvmxf12fdyias5mz8z90nixy88h-rustdesk-1.4.9/lib/rustdesk/rustdesk --cm
    Executable: /nix/store/g33aqqvmxf12fdyias5mz8z90nixy88h-rustdesk-1.4.9/lib/rustdesk/rustdesk
 Control Group: /user.slice/user-1002.slice/user@1002.service/app.slice/app-rustdesk@c982861bc6a4438e8e7b35b561e291ab.service
          Unit: user@1002.service
     User Unit: app-rustdesk@c982861bc6a4438e8e7b35b561e291ab.service
         Slice: user-1002.slice
     Owner UID: 1002 (user)
       Boot ID: 05e3f2169b70474ca8719e7946c9c121
    Machine ID: da46997997df4405b979152f4b4eb448
      Hostname: PC
       Storage: /var/lib/systemd/coredump/core.rustdesk.1002.05e3f2169b70474ca8719e7946c9c121.23412.1785175501000000.zst (present)
  Size on Disk: 4M
       Message: Process 23412 (rustdesk) of user 1002 dumped core.
                
                Module /nix/store/g33aqqvmxf12fdyias5mz8z90nixy88h-rustdesk-1.4.9/lib/rustdesk/rustdesk without build-id.
                Module [dso] without build-id.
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
                Module libdrm.so.2 without build-id.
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
                Module rustdesk without build-id.
                Stack trace of thread 23412:
                #0  0x000073996fa9eecc __pthread_kill_implementation (libc.so.6 + 0x9eecc)
                #1  0x000073996fa4216e raise (libc.so.6 + 0x4216e)
                #2  0x000073996fa29350 abort (libc.so.6 + 0x29350)
                #3  0x0000616555663a1a _RNvNtNtNtCs3J4XfAmKJCl_3std3sys3pal4unix14abort_internal (rustdesk + 0x3a6a1a)
                #4  0x0000616555662e89 _RNvNtCs3J4XfAmKJCl_3std7process5abort (rustdesk + 0x3a5e89)
                #5  0x0000616555662e99 _RNvCsd4bPYW8JRdE_7___rustc12___rust_abort (rustdesk + 0x3a5e99)
                #6  0x0000616555644c59 _RNvCsd4bPYW8JRdE_7___rustc18___rust_start_panic (rustdesk + 0x387c59)
                #7  0x0000616555662e79 _RNvCsd4bPYW8JRdE_7___rustc10rust_panic (rustdesk + 0x3a5e79)
                #8  0x000061655614050b _RNvNtCs3J4XfAmKJCl_3std9panicking15panic_with_hook (rustdesk + 0xe8350b)
                #9  0x0000616556159e11 _RNCNvNtCs3J4XfAmKJCl_3std9panicking13panic_handler0B5_ (rustdesk + 0xe9ce11)
                #10 0x0000616556159dc9 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace26___rust_end_short_backtraceNCNvNtB6_9panicking13panic_handler0zEB6_ (rustdesk + 0xe9cdc9)
                #11 0x000061655613e51c _RNvCsd4bPYW8JRdE_7___rustc17rust_begin_unwind (rustdesk + 0xe8151c)
                #12 0x00006165555ff48b _RNvNtCsfA0oJM0Xuz0_4core9panicking9panic_fmt (rustdesk + 0x34248b)
                #13 0x000061655566447e _RNvNtNtCs3J4XfAmKJCl_3std6thread5local18panic_access_error (rustdesk + 0x3a747e)
                #14 0x00006165557090de _RNvNtNtNtCslHAQxzzVyBC_6chrono6offset5local5inner6offset (rustdesk + 0x44c0de)
                #15 0x00006165557083b5 _RNvMNtNtCslHAQxzzVyBC_6chrono6offset5localNtB2_5Local3now (rustdesk + 0x44b3b5)
                #16 0x0000616555784573 _RNvMNtCsu6HUJQSf6T_12flexi_logger12deferred_nowNtB2_11DeferredNow6format (rustdesk + 0x4c7573)
                #17 0x0000616555795adc _RNvNtCsu6HUJQSf6T_12flexi_logger7formats10opt_format (rustdesk + 0x4d8adc)
                #18 0x0000616555793d36 _RNvMNtCsu6HUJQSf6T_12flexi_logger14primary_writerNtB2_13PrimaryWriter5write (rustdesk + 0x4d6d36)
                #19 0x00006165557921a6 _RNvXs_NtCsu6HUJQSf6T_12flexi_logger12flexi_loggerNtB4_11FlexiLoggerNtCswqvIIYscDY_3log3Log3log (rustdesk + 0x4d51a6)
                #20 0x0000616555e9c1af _RNvNtCswqvIIYscDY_3log13___private_api8log_impl (rustdesk + 0xbdf1af)
                #21 0x000061655585e119 _RNvNtCsj6HAFkPReSh_10hbb_common8platform24breakdown_signal_handler (rustdesk + 0x5a1119)
                #22 0x000073996fa422a0 __restore_rt (libc.so.6 + 0x422a0)
                #23 0x0000739967658ede n/a (libsciter-gtk.so + 0x458ede)
                #24 0x00007399677492e7 n/a (libsciter-gtk.so + 0x5492e7)
                #25 0x0000739967741274 n/a (libsciter-gtk.so + 0x541274)
                #26 0x0000739967746894 _ZN3gtk11application16clear_font_cacheEv (libsciter-gtk.so + 0x546894)
                #27 0x000073996752f594 n/a (libsciter-gtk.so + 0x32f594)
                #28 0x000073996767a8c2 n/a (libsciter-gtk.so + 0x47a8c2)
                #29 0x000073996767f037 n/a (libsciter-gtk.so + 0x47f037)
                #30 0x00007399677364d2 n/a (libsciter-gtk.so + 0x5364d2)
                #31 0x000073996767f037 n/a (libsciter-gtk.so + 0x47f037)
                #32 0x0000739967825670 n/a (libsciter-gtk.so + 0x625670)
                #33 0x00007399678707c6 n/a (libsciter-gtk.so + 0x6707c6)
                #34 0x0000739967827794 n/a (libsciter-gtk.so + 0x627794)
                #35 0x000073996fa44b01 __run_exit_handlers (libc.so.6 + 0x44b01)
                #36 0x000073996fa44bde exit (libc.so.6 + 0x44bde)
                #37 0x000073996fa2b28c __libc_start_call_main (libc.so.6 + 0x2b28c)
                #38 0x000073996fa2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #39 0x0000616555680e65 _start (rustdesk + 0x3c3e65)
                
                Stack trace of thread 23418:
                #0  0x000073996faa5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x000073996fa9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x000073996fa99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x000073996fb24375 epoll_wait (libc.so.6 + 0x124375)
                #4  0x0000616556258df0 _RNvMNtNtNtCsas4XJyAgEut_5tokio7runtime2io6driverNtB2_6Driver4turn (rustdesk + 0xf9bdf0)
                #5  0x0000616556259650 _RNvMs_NtNtCsas4XJyAgEut_5tokio7runtime4timeNtB4_6Driver13park_internal (rustdesk + 0xf9c650)
                #6  0x000061655625c923 _RNvMs1_NtNtNtCsas4XJyAgEut_5tokio7runtime9scheduler14current_threadNtB5_7Context4park (rustdesk + 0xf9f923)
                #7  0x0000616555d7116b _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtCs5qdFGT3Ry8B_11librustdesk12ui_interface20check_connect_status0uEB1d_ (rustdesk + 0xab416b)
                #8  0x0000616555de9144 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs5qdFGT3Ry8B_11librustdesk12ui_interface20check_connect_status0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB19_ (rustdesk + 0xb2c144)
                #9  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #10 0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #11 0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23419:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000073996febc3d7 g_cond_wait (libglib-2.0.so.0 + 0x9a3d7)
                #2  0x000073996fe4c06c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06c)
                #3  0x000073996fe4c568 g_async_queue_pop (libglib-2.0.so.0 + 0x2a568)
                #4  0x000073996f9f19c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x000073996febcbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                #6  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #7  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23420:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000073996febc3d7 g_cond_wait (libglib-2.0.so.0 + 0x9a3d7)
                #2  0x000073996fe4c06c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06c)
                #3  0x000073996febce64 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9ae64)
                #4  0x000073996febcbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23421:
                #0  0x000073996faa5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x000073996fa9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x000073996fa99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x000073996fb16776 ppoll (libc.so.6 + 0x116776)
                #4  0x000073996fe882c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                #5  0x000073996fe88a9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                #6  0x000073996fe88af1 glib_worker_main (libglib-2.0.so.0 + 0x66af1)
                #7  0x000073996febcbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                #8  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #9  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23424:
                #0  0x000073996faa5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x000073996fa9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x000073996fa99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x000073996fb24375 epoll_wait (libc.so.6 + 0x124375)
                #4  0x0000616556258df0 _RNvMNtNtNtCsas4XJyAgEut_5tokio7runtime2io6driverNtB2_6Driver4turn (rustdesk + 0xf9bdf0)
                #5  0x0000616556259aec _RNvMs2_NtNtCsas4XJyAgEut_5tokio7runtime6driverNtB5_7IoStack4park (rustdesk + 0xf9caec)
                #6  0x000061655625980b _RNvMs_NtNtCsas4XJyAgEut_5tokio7runtime4timeNtB4_6Driver13park_internal (rustdesk + 0xf9c80b)
                #7  0x000061655625c923 _RNvMs1_NtNtNtCsas4XJyAgEut_5tokio7runtime9scheduler14current_threadNtB5_7Context4park (rustdesk + 0xf9f923)
                #8  0x0000616555cd458b _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvMs1_NtNtCs5qdFGT3Ry8B_11librustdesk2ui2cmNtB1f_23SciterConnectionManager3new0uEB1j_ (rustdesk + 0xa1758b)
                #9  0x0000616555dcd4c8 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvMs1_NtNtCs5qdFGT3Ry8B_11librustdesk2ui2cmNtB1b_23SciterConnectionManager3new0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1f_ (rustdesk + 0xb104c8)
                #10 0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #11 0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #12 0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23422:
                #0  0x000073996faa5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                #1  0x000073996fa9910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                #2  0x000073996fa99184 __syscall_cancel (libc.so.6 + 0x99184)
                #3  0x000073996fb16776 ppoll (libc.so.6 + 0x116776)
                #4  0x000073996fe882c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                #5  0x000073996fe88cf7 g_main_loop_run (libglib-2.0.so.0 + 0x66cf7)
                #6  0x000073996e34316e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14316e)
                #7  0x000073996febcbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                #8  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #9  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23427:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23428:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23430:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23433:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x0000616555782b06 _RNCNvMs1_NtNtNtCs3J4XfAmKJCl_3std4sync4mpmc4listINtB7_7ChannelNtNtNtNtNtCsu6HUJQSf6T_12flexi_logger7writers15file_log_writer5state16list_and_cleanup22MessageToCleanupThreadE4recvs_0B18_ (rustdesk + 0x4c5b06)
                #2  0x00006165557817e8 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtNtNtNtCsu6HUJQSf6T_12flexi_logger7writers15file_log_writer5state16list_and_cleanup20start_cleanup_thread0uEB1j_ (rustdesk + 0x4c47e8)
                #3  0x000061655578144b _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvNtNtNtNtCsu6HUJQSf6T_12flexi_logger7writers15file_log_writer5state16list_and_cleanup20start_cleanup_thread0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1f_ (rustdesk + 0x4c444b)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23426:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23425:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23429:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23432:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                
                Stack trace of thread 23431:
                #0  0x000073996fb21c4d syscall (libc.so.6 + 0x121c4d)
                #1  0x000061655564e498 _RNvMs8_NtCs3CGkGPKN9WP_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (rustdesk + 0x391498)
                #2  0x0000616555f35282 _RINvNtNtCs3J4XfAmKJCl_3std3sys9backtrace28___rust_begin_short_backtraceNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1f_12DefaultSpawnNtB1f_11ThreadSpawn5spawn0uEB1h_ (rustdesk + 0xc78282)
                #3  0x0000616555f381a5 _RNSNvYNCINvNtNtCs3J4XfAmKJCl_3std6thread9lifecycle15spawn_uncheckedNCNvXs0_NtCs3CGkGPKN9WP_10rayon_core8registryNtB1b_12DefaultSpawnNtB1b_11ThreadSpawn5spawn0uEs_0INtNtNtCsfA0oJM0Xuz0_4core3ops8function6FnOnceuE9call_once6vtableB1d_ (rustdesk + 0xc7b1a5)
                #4  0x000061655615a9ff _RNvNvMs0_NtNtNtCs3J4XfAmKJCl_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rustdesk + 0xe9d9ff)
                #5  0x000073996fa9ce53 start_thread (libc.so.6 + 0x9ce53)
                #6  0x000073996fb2407c __clone3 (libc.so.6 + 0x12407c)
                ELF object binary architecture: AMD x86-64
```

## Maintainers
@ocfox @Leixb
