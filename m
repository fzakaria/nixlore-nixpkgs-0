From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Thu, 31 Jul 2025 20:48:48 +0000
Message-ID: <429486.c3141294863@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3141294863
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tips. I was already on 25.05 before and the hardware did not change. 

`dmesg` does not bring up anything. `journaltctl -xe` shows the coredump/stacktrace (same as above I guess)

> 
> 
>                                                 Module /nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin/.inkscape-wrapped without build-id.
>                                                 Module libdav1d.so.7 without build-id.
>                                                 Module librsvg-2.so.2 without build-id.
>                                                 Module libpixbufloader_svg.so without build-id.
>                                                 Module libcap.so.2 without build-id.
>                                                 Module libkeyutils.so.1 without build-id.
>                                                 Module libkrb5support.so.0 without build-id.
>                                                 Module libcom_err.so.3 without build-id.
>                                                 Module libk5crypto.so.3 without build-id.
>                                                 Module libkrb5.so.3 without build-id.
>                                                 Module libunistring.so.5 without build-id.
>                                                 Module libjson-glib-1.0.so.0 without build-id.
>                                                 Module libicudata.so.76 without build-id.
>                                                 Module libsharpyuv.so.0 without build-id.
>                                                 Module libwebp.so.7 without build-id.
>                                                 Module liblzma.so.5 without build-id.
>                                                 Module libLerc.so.4 without build-id.
>                                                 Module libdeflate.so.0 without build-id.
>                                                 Module libplds4.so without build-id.
>                                                 Module libnssutil3.so without build-id.
>                                                 Module libzstd.so.1 without build-id.
>                                                 Module libgssapi_krb5.so.2 without build-id.
>                                                 Module libpsl.so.5 without build-id.
>                                                 Module libssh2.so.1 without build-id.
>                                                 Module libidn2.so.0 without build-id.
>                                                 Module libnghttp2.so.14 without build-id.
>                                                 Module libbrotlicommon.so.1 without build-id.
>                                                 Module libdatrie.so.1 without build-id.
>                                                 Module libXdmcp.so.6 without build-id.
>                                                 Module libXau.so.6 without build-id.
>                                                 Module libdouble-conversion.so.3 without build-id.
>                                                 Module libaspell.so.15 without build-id.
>                                                 Module libXinerama.so.1 without build-id.
>                                                 Module libXrandr.so.2 without build-id.
>                                                 Module libXcomposite.so.1 without build-id.
>                                                 Module libXdamage.so.1 without build-id.
>                                                 Module libXcursor.so.1 without build-id.
>                                                 Module libxkbcommon.so.0 without build-id.
>                                                 Module libselinux.so.1 without build-id.
>                                                 Module libXfixes.so.3 without build-id.
>                                                 Module libtinysparql-3.0.so.0 without build-id.
>                                                 Module libXi.so.6 without build-id.
>                                                 Module libicui18n.so.76 without build-id.
>                                                 Module libicuuc.so.76 without build-id.
>                                                 Module libwpd-0.10.so.10 without build-id.
>                                                 Module libtiff.so.6 without build-id.
>                                                 Module libnspr4.so without build-id.
>                                                 Module libplc4.so without build-id.
>                                                 Module libnss3.so without build-id.
>                                                 Module libsmime3.so without build-id.
>                                                 Module libopenjp2.so.7 without build-id.
>                                                 Module libpcre2-8.so.0 without build-id.
>                                                 Module libexpat.so.1 without build-id.
>                                                 Module libbrotlidec.so.1 without build-id.
>                                                 Module libbz2.so.1 without build-id.
>                                                 Module libgraphite2.so.3 without build-id.
>                                                 Module libffi.so.8 without build-id.
>                                                 Module libthai.so.0 without build-id.
>                                                 Module libfribidi.so.0 without build-id.
>                                                 Module libxcb-shm.so.0 without build-id.
>                                                 Module libxcb-render.so.0 without build-id.
>                                                 Module libxcb.so.1 without build-id.
>                                                 Module libXrender.so.1 without build-id.
>                                                 Module lib2geom.so.1.4.0 without build-id.
>                                                 Module libgcc_s.so.1 without build-id.
>                                                 Module libgomp.so.1 without build-id.
>                                                 Module libstdc++.so.6 without build-id.
>                                                 Module libXext.so.6 without build-id.
>                                                 Module libX11.so.6 without build-id.
>                                                 Module libICE.so.6 without build-id.
>                                                 Module libSM.so.6 without build-id.
>                                                 Module libepoxy.so.0 without build-id.
>                                                 Module libxml2.so.2 without build-id.
>                                                 Module libxslt.so.1 without build-id.
>                                                 Module libenchant-2.so.2 without build-id.
>                                                 Module libgspell-1.so.3 without build-id.
>                                                 Module libz.so.1 without build-id.
>                                                 Module libsigc-2.0.so.0 without build-id.
>                                                 Module libcairomm-1.0.so.1 without build-id.
>                                                 Module libglibmm-2.4.so.1 without build-id.
>                                                 Module libpangomm-1.4.so.1 without build-id.
>                                                 Module libgiomm-2.4.so.1 without build-id.
>                                                 Module libgdkmm-3.0.so.1 without build-id.
>                                                 Module libatkmm-1.6.so.1 without build-id.
>                                                 Module libgtkmm-3.0.so.1 without build-id.
>                                                 Module libpotrace.so.0 without build-id.
>                                                 Module libpng16.so.16 without build-id.
>                                                 Module libjpeg.so.62 without build-id.
>                                                 Module libcdr-0.1.so.1 without build-id.
>                                                 Module libvisio-0.1.so.1 without build-id.
>                                                 Module librevenge-stream-0.0.so.0 without build-id.
>                                                 Module librevenge-0.0.so.0 without build-id.
>                                                 Module libwpg-0.3.so.3 without build-id.
>                                                 Module libpoppler-glib.so.8 without build-id.
>                                                 Module libpoppler.so.149 without build-id.
>                                                 Module liblcms2.so.2 without build-id.
>                                                 Module libgslcblas.so.0 without build-id.
>                                                 Module libgsl.so.28 without build-id.
>                                                 Module libfreetype.so.6 without build-id.
>                                                 Module libfontconfig.so.1 without build-id.
>                                                 Module libharfbuzz.so.0 without build-id.
>                                                 Module libpango-1.0.so.0 without build-id.
>                                                 Module libpangoft2-1.0.so.0 without build-id.
>                                                 Module libpangocairo-1.0.so.0 without build-id.
>                                                 Module libboost_system.so.1.87.0 without build-id.
>                                                 Module libboost_atomic.so.1.87.0 without build-id.
>                                                 Module libboost_filesystem.so.1.87.0 without build-id.
>                                                 Module libinkscape_base.so.1.4.2.0 without build-id.
>                                                 Stack trace of thread 674598:
>                                                 #0  0x0000fffebeac1454 __pthread_kill_implementation (libc.so.6 + 0x91454)
>                                                 #1  0x0000fffebea6b75c raise (libc.so.6 + 0x3b75c)
>                                                 #2  0x0000fffec1821398 g_log_default_handler (libglib-2.0.so.0 + 0x71398)
>                                                 #3  0x0000fffec18216b0 g_logv (libglib-2.0.so.0 + 0x716b0)
>                                                 #4  0x0000fffec1821954 g_log (libglib-2.0.so.0 + 0x71954)
>                                                 #5  0x0000fffec03ab99c _ZN4Glib25exception_handlers_invokeEv (libglibmm-2.4.so.1 + 0x6b99c)
>                                                 #6  0x0000fffec03b4c60 _ZN4Glib17SignalProxyNormal19slot0_void_callbackEP8_GObjectPv (libglibmm-2.4.so.1 + 0x74c60)
>                                                 #7  0x0000fffec1fe9858 g_closure_invoke (libgobject-2.0.so.0 + 0x19858)
>                                                 #8  0x0000fffec2000fd4 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x30fd4)
>                                                 #9  0x0000fffec200274c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3274c)
>                                                 #10 0x0000fffec20082b4 g_signal_emit_valist (libgobject-2.0.so.0 + 0x382b4)
>                                                 #11 0x0000fffec200836c g_signal_emit (libgobject-2.0.so.0 + 0x3836c)
>                                                 #12 0x0000fffebf8cfbb8 g_application_real_local_command_line (libgio-2.0.so.0 + 0x10fbb8)
>                                                 #13 0x0000fffebf8cfd40 g_application_run (libgio-2.0.so.0 + 0x10fd40)
>                                                 #14 0x00000000004034bc main (/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin/.inkscape-wrapped + 0x34bc)
>                                                 #15 0x0000fffebea562b4 __libc_start_call_main (libc.so.6 + 0x262b4)
>                                                 #16 0x0000fffebea56398 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x26398)
>                                                 #17 0x0000000000403f30 _start (/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin/.inkscape-wrapped + 0x3f30)
> 
>                                                 Stack trace of thread 674600:
>                                                 #0  0x0000fffebeb226fc ppoll (libc.so.6 + 0xf26fc)
>                                                 #1  0x0000fffec18181c0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x681c0)
>                                                 #2  0x0000fffec1818b3c g_main_context_iteration (libglib-2.0.so.0 + 0x68b3c)
>                                                 #3  0x0000fffec1818bac glib_worker_main (libglib-2.0.so.0 + 0x68bac)
>                                                 #4  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674717:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674716:
>                                                 #0  0x0000fffebeb2bee4 syscall (libc.so.6 + 0xfbee4)
>                                                 #1  0x0000fffec184d5c8 g_cond_wait_until (libglib-2.0.so.0 + 0x9d5c8)
>                                                 #2  0x0000fffec17d9efc g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29efc)
>                                                 #3  0x0000fffec184e03c g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9e03c)
>                                                 #4  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674599:
>                                                 #0  0x0000fffebeb2bee4 syscall (libc.so.6 + 0xfbee4)
>                                                 #1  0x0000fffec184cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
>                                                 #2  0x0000fffec17d9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
>                                                 #3  0x0000fffec184dc44 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9dc44)
>                                                 #4  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674602:
>                                                 #0  0x0000fffebeb2bee4 syscall (libc.so.6 + 0xfbee4)
>                                                 #1  0x0000fffec184cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
>                                                 #2  0x0000fffec17d9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
>                                                 #3  0x0000fffec17da508 g_async_queue_pop (libglib-2.0.so.0 + 0x2a508)
>                                                 #4  0x0000fffec210d920 fc_thread_func (libpangoft2-1.0.so.0 + 0xd920)
>                                                 #5  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #6  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #7  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674601:
>                                                 #0  0x0000fffebeb226fc ppoll (libc.so.6 + 0xf26fc)
>                                                 #1  0x0000fffec18181c0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x681c0)
>                                                 #2  0x0000fffec1818e0c g_main_loop_run (libglib-2.0.so.0 + 0x68e0c)
>                                                 #3  0x0000fffebf917960 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x157960)
>                                                 #4  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674606:
>                                                 #0  0x0000fffebeb2bee4 syscall (libc.so.6 + 0xfbee4)
>                                                 #1  0x0000fffec184cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
>                                                 #2  0x0000fffec17d9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
>                                                 #3  0x0000fffec17da508 g_async_queue_pop (libglib-2.0.so.0 + 0x2a508)
>                                                 #4  0x0000fffec210d8a4 fc_thread_func (libpangoft2-1.0.so.0 + 0xd8a4)
>                                                 #5  0x0000fffec184d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
>                                                 #6  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #7  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674718:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674720:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674719:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674721:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674722:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
> 
>                                                 Stack trace of thread 674723:
>                                                 #0  0x0000fffebeabb4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
>                                                 #1  0x0000fffebeabe704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
>                                                 #2  0x0000fffec3671eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
>                                                 #3  0x0000fffec3685b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
>                                                 #4  0x0000fffec367cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
>                                                 #5  0x0000fffebeabf54c start_thread (libc.so.6 + 0x8f54c)
>                                                 #6  0x0000fffebeb2e6cc thread_start (libc.so.6 + 0xfe6cc)
>                                                 ELF object binary architecture: AARCH64
>
