From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megapixels, snapshot: crash on startup
Date: Wed, 22 Jul 2026 23:33:10 +0000
Message-ID: <544715.c5052698268@nixpkgs.nixlore.dev>
In-Reply-To: <544715@nixpkgs.nixlore.dev>
References: <544715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544715#issuecomment-5052698268
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snapshot:
```
           PID: 1202838 (.snapshot-wrapp)
           TID: 1202906 (pipewire-main-l)
           UID: 1002 (user)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2026-07-23 01:21:38 CEST (5s ago)
  Command Line: snapshot
    Executable: /nix/store/9vqds0yxfkvw4gl1wycaw2a1gwhqfrbl-snapshot-50.0/bin/.snapshot-wrapped
 Control Group: /user.slice/user-1002.slice/user@1002.service/app.slice/app-org.kde.konsole-1144931.scope/tab(1199688).scope
          Unit: user@1002.service
     User Unit: app-org.kde.konsole-1144931.scope
         Slice: user-1002.slice
     Owner UID: 1002 (user)
       Boot ID: 28b7f2e15d0041e8acf9dfd4804a8195
    Machine ID: da46997997df4405b979152f4b4eb448
      Hostname: PC
       Storage: /var/lib/systemd/coredump/core.\x2esnapshot-wrapp.1002.28b7f2e15d0041e8acf9dfd4804a8195.1202838.1784762498000000.zst (present)
  Size on Disk: 9.8M
       Message: Process 1202838 (.snapshot-wrapp) of user 1002 dumped core.
                
                Module libogg.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libvpx.so.12 without build-id.
                Module libdisplay-info.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libGLESv2.so.2 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libgbm.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libgstgtk4.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libfyaml.so.0 without build-id.
                Module libxmlb.so.2 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module liblzo2.so.2 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libappstream.so.5 without build-id.
                Module libunwind.so.8 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libseccomp.so.2 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libtiff.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libglycin-2.so.0 without build-id.
                Module libgraphene-1.0.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libglycin-gtk4-2.so.0 without build-id.
                Module .snapshot-wrapped without build-id.
                Stack trace of thread 1202906:
                #0  0x0000000000000003 n/a (n/a + 0x0)
                #1  0x00007ee7c13ba581 process_remote (libpipewire-module-protocol-native.so + 0x14581)
                #2  0x00007ee7c13bad70 on_remote_data (libpipewire-module-protocol-native.so + 0x14d70)
                #3  0x00007ee7d043e816 loop_iterate (libspa-support.so + 0x9816)
                #4  0x00007ee7c97beb01 do_loop (libpipewire-0.3.so.0 + 0xc5b01)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202839:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee8002c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007ee800338ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202838:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7d043d1ab loop_wait (libspa-support.so + 0x81ab)
                #5  0x00007ee7d04a3d40 gst_pipewire_device_provider_start (libgstpipewire.so + 0x31d40)
                #6  0x00007ee7ffd856f4 gst_device_provider_start (libgstreamer-1.0.so.0 + 0x766f4)
                #7  0x000055e964ee1305 _ZN4glib20main_context_futures55_$LT$impl$u20$glib..auto..main_context..MainContext$GT$25spawn_local_with_priority28_$u7b$$u7b$closure$u7d$$u7d$17h4951d48aac753667E (.snapshot-wrapped + 0xd6305)
                #8  0x000055e964ec25ad _ZN4glib20main_context_futures10TaskSource8dispatch17hd579879541eff7faE (.snapshot-wrapped + 0xb75ad)
                #9  0x00007ee800300c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #10 0x00007ee800304218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                #11 0x00007ee800304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #12 0x00007ee800100cd5 g_application_run (libgio-2.0.so.0 + 0x100cd5)
                #13 0x000055e964f5f61b _ZN8snapshot4main17h410710738d06315cE (.snapshot-wrapped + 0x15461b)
                #14 0x000055e964f84576 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17haf780c6c8182156fE (.snapshot-wrapped + 0x179576)
                #15 0x000055e964f65196 main (.snapshot-wrapped + 0x15a196)
                #16 0x00007ee7ff62b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #17 0x00007ee7ff62b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #18 0x000055e964e4f1d5 _start (.snapshot-wrapped + 0x441d5)
                
                Stack trace of thread 1202844:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202840:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007ee800304b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202855:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202897:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffdf243d gst_task_func (libgstreamer-1.0.so.0 + 0xe343d)
                #3  0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202865:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202842:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee8002c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007ee8002c85a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x00007ee7ffc3c9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202859:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202868:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202841:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee800143a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202866:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202901:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff725935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007ee7d0461fb5 impl_pollfd_wait (libspa-support.so + 0x2cfb5)
                #5  0x00007ee7d043e73b loop_iterate (libspa-support.so + 0x973b)
                #6  0x00007ee7c97beb01 do_loop (libpipewire-0.3.so.0 + 0xc5b01)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202870:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202891:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202869:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202845:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007ee7f924586d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202861:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ff08c6af _event_thread_main (libgstgl-1.0.so.0 + 0x336af)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202903:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffeeff48 gst_data_queue_push (libgstbase-1.0.so.0 + 0x66f48)
                #3  0x00007ee7f8999cf0 gst_multi_queue_chain (libgstcoreelements.so + 0x36cf0)
                #4  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #5  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #6  0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #7  0x00007ee7ffedbcd0 gst_base_transform_chain (libgstbase-1.0.so.0 + 0x52cd0)
                #8  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #9  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #10 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #11 0x00007ee7ffd961dd gst_proxy_pad_chain_default (libgstreamer-1.0.so.0 + 0x871dd)
                #12 0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #13 0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #14 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #15 0x00007ee7ffd961dd gst_proxy_pad_chain_default (libgstreamer-1.0.so.0 + 0x871dd)
                #16 0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #17 0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #18 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #19 0x00007ee7f899c58a gst_multi_queue_loop (libgstcoreelements.so + 0x3958a)
                #20 0x00007ee7ffdf2656 gst_task_func (libgstreamer-1.0.so.0 + 0xe3656)
                #21 0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #22 0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #23 0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #24 0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202857:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202888:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ff08c6af _event_thread_main (libgstgl-1.0.so.0 + 0x336af)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202886:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202876:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7b9701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x00007ee7b96e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x00007ee7b9701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202900:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffeeff48 gst_data_queue_push (libgstbase-1.0.so.0 + 0x66f48)
                #3  0x00007ee7f8999cf0 gst_multi_queue_chain (libgstcoreelements.so + 0x36cf0)
                #4  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #5  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #6  0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #7  0x00007ee7ffd961dd gst_proxy_pad_chain_default (libgstreamer-1.0.so.0 + 0x871dd)
                #8  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #9  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #10 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #11 0x00007ee7c302aeda gst_matroska_demux_parse_blockgroup_or_simpleblock.isra.0 (libgstmatroska.so + 0x19eda)
                #12 0x00007ee7c30348cc gst_matroska_demux_parse_id (libgstmatroska.so + 0x238cc)
                #13 0x00007ee7c3039519 gst_matroska_demux_loop (libgstmatroska.so + 0x28519)
                #14 0x00007ee7ffdf2656 gst_task_func (libgstreamer-1.0.so.0 + 0xe3656)
                #15 0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #16 0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #17 0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #18 0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202860:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ff08c6af _event_thread_main (libgstgl-1.0.so.0 + 0x336af)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202890:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202887:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ff08c6af _event_thread_main (libgstgl-1.0.so.0 + 0x336af)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202867:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee80033897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007ee8002c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007ee800339452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202884:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ffc71c0c gst_play_main (libgstplay-1.0.so.0 + 0x12c0c)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202889:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007ee7ff717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007ee800304308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007ee800304d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007ee7ff08b35e gst_gl_context_create_thread (libgstgl-1.0.so.0 + 0x3235e)
                #7  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202892:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x000055e964fe904b _RNvMNtNtNtNtCs2eChDrJwz42_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (.snapshot-wrapped + 0x1de04b)
                #2  0x000055e964eabcc7 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hbde9f1c654e97f94E (.snapshot-wrapped + 0xa0cc7)
                #3  0x000055e964eab8c8 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0667af6ecfd7939fE (.snapshot-wrapped + 0xa08c8)
                #4  0x000055e964fe979e _RNvNvMs0_NtNtNtCs2eChDrJwz42_3std3sys6thread4unixNtB7_6Thread3new12thread_start (.snapshot-wrapped + 0x1de79e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202856:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202893:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffdf243d gst_task_func (libgstreamer-1.0.so.0 + 0xe343d)
                #3  0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #4  0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202894:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x000055e964fe904b _RNvMNtNtNtNtCs2eChDrJwz42_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (.snapshot-wrapped + 0x1de04b)
                #2  0x000055e964ed5775 _ZN7parking5Inner4park17h486ab1d0ca927967E (.snapshot-wrapped + 0xca775)
                #3  0x000055e964ea0c95 _ZN8async_io6driver9main_loop17h8d14141edb58d5aeE (.snapshot-wrapped + 0x95c95)
                #4  0x000055e964ea03f9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h267c2860880ae909E (.snapshot-wrapped + 0x953f9)
                #5  0x000055e964ea25f8 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h32ffb556911b0781E (.snapshot-wrapped + 0x975f8)
                #6  0x000055e964fe979e _RNvNvMs0_NtNtNtCs2eChDrJwz42_3std3sys6thread4unixNtB7_6Thread3new12thread_start (.snapshot-wrapped + 0x1de79e)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202904:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffdac2e1 do_probe_callbacks (libgstreamer-1.0.so.0 + 0x9d2e1)
                #3  0x00007ee7ffdb0f09 gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa1f09)
                #4  0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #5  0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #6  0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #7  0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #8  0x00007ee7ffdbb4e7 event_forward_func (libgstreamer-1.0.so.0 + 0xac4e7)
                #9  0x00007ee7ffdb6f72 gst_pad_forward (libgstreamer-1.0.so.0 + 0xa7f72)
                #10 0x00007ee7ffdb713b gst_pad_event_default (libgstreamer-1.0.so.0 + 0xa813b)
                #11 0x00007ee7ffdaff7b gst_pad_send_event_unchecked (libgstreamer-1.0.so.0 + 0xa0f7b)
                #12 0x00007ee7ffdb09cb gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa19cb)
                #13 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #14 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #15 0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #16 0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #17 0x00007ee7ffdbb4e7 event_forward_func (libgstreamer-1.0.so.0 + 0xac4e7)
                #18 0x00007ee7ffdb6f72 gst_pad_forward (libgstreamer-1.0.so.0 + 0xa7f72)
                #19 0x00007ee7ffdb713b gst_pad_event_default (libgstreamer-1.0.so.0 + 0xa813b)
                #20 0x00007ee7ffdaff7b gst_pad_send_event_unchecked (libgstreamer-1.0.so.0 + 0xa0f7b)
                #21 0x00007ee7ffdb09cb gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa19cb)
                #22 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #23 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #24 0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #25 0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #26 0x00007ee7ffdbb4e7 event_forward_func (libgstreamer-1.0.so.0 + 0xac4e7)
                #27 0x00007ee7ffdb6f72 gst_pad_forward (libgstreamer-1.0.so.0 + 0xa7f72)
                #28 0x00007ee7ffdb713b gst_pad_event_default (libgstreamer-1.0.so.0 + 0xa813b)
                #29 0x00007ee7ffdaff7b gst_pad_send_event_unchecked (libgstreamer-1.0.so.0 + 0xa0f7b)
                #30 0x00007ee7ffdb09cb gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa19cb)
                #31 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #32 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #33 0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #34 0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #35 0x00007ee7ffdaff7b gst_pad_send_event_unchecked (libgstreamer-1.0.so.0 + 0xa0f7b)
                #36 0x00007ee7ffdb09cb gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa19cb)
                #37 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #38 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #39 0x00007ee7ffdb0e48 gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa1e48)
                #40 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #41 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #42 0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #43 0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #44 0x00007ee7f899c639 gst_multi_queue_loop (libgstcoreelements.so + 0x39639)
                #45 0x00007ee7ffdf2656 gst_task_func (libgstreamer-1.0.so.0 + 0xe3656)
                #46 0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #47 0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #48 0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #49 0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202854:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202858:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202862:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7b9701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x00007ee7b96e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x00007ee7b9701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202863:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7b9701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x00007ee7b96e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x00007ee7b9701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202864:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202875:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7b9701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x00007ee7b96e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x00007ee7b9701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202878:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7b9701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x00007ee7b96e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x00007ee7b9701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202885:
                #0  0x00007ee7ff6a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007ee7ff69a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007ee7ff69a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007ee7ff69d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007ee7e0f47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x00007ee7e0efa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x00007ee7e0f47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202895:
                #0  0x000055e964e9b7fd _ZN8async_io7reactor11ReactorLock5react17hd9360ff972d83f5dE (.snapshot-wrapped + 0x907fd)
                #1  0x000055e9650bf6f0 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hb42a8708031c2094E (.snapshot-wrapped + 0x2b46f0)
                #2  0x000055e96505e068 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h214d7fc141a307d5E (.snapshot-wrapped + 0x253068)
                #3  0x000055e964fe979e _RNvNvMs0_NtNtNtCs2eChDrJwz42_3std3sys6thread4unixNtB7_6Thread3new12thread_start (.snapshot-wrapped + 0x1de79e)
                #4  0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #5  0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202902:
                #0  0x00007ee7ff72320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007ee800338457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007ee7ffeeff48 gst_data_queue_push (libgstbase-1.0.so.0 + 0x66f48)
                #3  0x00007ee7f8999cf0 gst_multi_queue_chain (libgstcoreelements.so + 0x36cf0)
                #4  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #5  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #6  0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #7  0x00007ee7ffedbcd0 gst_base_transform_chain (libgstbase-1.0.so.0 + 0x52cd0)
                #8  0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #9  0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #10 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #11 0x00007ee7ffd961dd gst_proxy_pad_chain_default (libgstreamer-1.0.so.0 + 0x871dd)
                #12 0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #13 0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #14 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #15 0x00007ee7ffd961dd gst_proxy_pad_chain_default (libgstreamer-1.0.so.0 + 0x871dd)
                #16 0x00007ee7ffdaecf0 gst_pad_chain_data_unchecked (libgstreamer-1.0.so.0 + 0x9fcf0)
                #17 0x00007ee7ffdb1de5 gst_pad_push_data (libgstreamer-1.0.so.0 + 0xa2de5)
                #18 0x00007ee7ffdb9ea9 gst_pad_push (libgstreamer-1.0.so.0 + 0xaaea9)
                #19 0x00007ee7f899c58a gst_multi_queue_loop (libgstcoreelements.so + 0x3958a)
                #20 0x00007ee7ffdf2656 gst_task_func (libgstreamer-1.0.so.0 + 0xe3656)
                #21 0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #22 0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #23 0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #24 0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1202905:
                #0  0x00007ee8015c9221 do_lookup_x (ld-linux-x86-64.so.2 + 0xb221)
                #1  0x00007ee8015c9e82 _dl_lookup_symbol_x (ld-linux-x86-64.so.2 + 0xbe82)
                #2  0x00007ee8015ce660 _dl_relocate_object_no_relro (ld-linux-x86-64.so.2 + 0x10660)
                #3  0x00007ee8015d0671 _dl_relocate_object (ld-linux-x86-64.so.2 + 0x12671)
                #4  0x00007ee8015cc4e7 dl_open_worker_begin (ld-linux-x86-64.so.2 + 0xe4e7)
                #5  0x00007ee8015c0486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #6  0x00007ee8015cb8ec dl_open_worker (ld-linux-x86-64.so.2 + 0xd8ec)
                #7  0x00007ee8015c0486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #8  0x00007ee8015cbdba _dl_open (ld-linux-x86-64.so.2 + 0xddba)
                #9  0x00007ee7ff699b24 dlopen_doit (libc.so.6 + 0x99b24)
                #10 0x00007ee8015c0486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #11 0x00007ee8015c05d9 _dl_catch_error (ld-linux-x86-64.so.2 + 0x25d9)
                #12 0x00007ee7ff699593 _dlerror_run (libc.so.6 + 0x99593)
                #13 0x00007ee7ff699beb dlopen@GLIBC_2.2.5 (libc.so.6 + 0x99beb)
                #14 0x00007ee80141e95b g_module_open_full (libgmodule-2.0.so.0 + 0x295b)
                #15 0x00007ee7ffdc441f _priv_gst_plugin_load_file_for_registry (libgstreamer-1.0.so.0 + 0xb541f)
                #16 0x00007ee7ffdc54ef gst_plugin_load_by_name (libgstreamer-1.0.so.0 + 0xb64ef)
                #17 0x00007ee7ffdc6094 gst_plugin_feature_load (libgstreamer-1.0.so.0 + 0xb7094)
                #18 0x00007ee7ffd8eeab gst_element_factory_create_with_properties (libgstreamer-1.0.so.0 + 0x7feab)
                #19 0x00007ee7c3488581 mq_slot_check_reconfiguration (libgstplayback.so + 0x29581)
                #20 0x00007ee7c3489cbc idle_reconfigure (libgstplayback.so + 0x2acbc)
                #21 0x00007ee7ffdb361d gst_pad_add_probe (libgstreamer-1.0.so.0 + 0xa461d)
                #22 0x00007ee7c3484a7c handle_stream_switch (libgstplayback.so + 0x25a7c)
                #23 0x00007ee7c348a6d9 multiqueue_src_probe (libgstplayback.so + 0x2b6d9)
                #24 0x00007ee7ffdacbc1 probe_hook_marshal (libgstreamer-1.0.so.0 + 0x9dbc1)
                #25 0x00007ee8002f0c17 g_hook_list_marshal (libglib-2.0.so.0 + 0x52c17)
                #26 0x00007ee7ffdac209 do_probe_callbacks (libgstreamer-1.0.so.0 + 0x9d209)
                #27 0x00007ee7ffdb0b41 gst_pad_push_event_unchecked (libgstreamer-1.0.so.0 + 0xa1b41)
                #28 0x00007ee7ffdb151d push_sticky (libgstreamer-1.0.so.0 + 0xa251d)
                #29 0x00007ee7ffdadd64 events_foreach (libgstreamer-1.0.so.0 + 0x9ed64)
                #30 0x00007ee7ffdb11ec check_sticky (libgstreamer-1.0.so.0 + 0xa21ec)
                #31 0x00007ee7ffdbb363 gst_pad_push_event (libgstreamer-1.0.so.0 + 0xac363)
                #32 0x00007ee7f899c639 gst_multi_queue_loop (libgstcoreelements.so + 0x39639)
                #33 0x00007ee7ffdf2656 gst_task_func (libgstreamer-1.0.so.0 + 0xe3656)
                #34 0x00007ee8003393fa g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b3fa)
                #35 0x00007ee800338c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #36 0x00007ee7ff69dd53 start_thread (libc.so.6 + 0x9dd53)
                #37 0x00007ee7ff72563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
