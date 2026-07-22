From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: megapixels, snapshot: crash on startup
Date: Wed, 22 Jul 2026 23:29:56 +0000
Message-ID: <544715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544715
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I am on a KDE system and tried installing snapshot or megapixels (both GTK apps that seem to use similar tech) through nix shell and run them.

both crash at startup. To make sure this is not a packaging issue, I also report it here. The upstream report is at https://gitlab.com/megapixels-org/Megapixels/-/work_items/39

### Steps to reproduce

1. install NixOS unstable with kde on a laptop with an internal usb webcam
2. install megapixels or snapshot through nix shell
3. run it

### Expected behaviour

not crash

### Screenshots

_No response_

### Relevant log output

megapixels:
```console
           PID: 1199857 (.megapixels-wra)
           TID: 1199865 (megapixels-pr)
           UID: 1002 (user)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2026-07-23 01:16:23 CEST (7s ago)
  Command Line: megapixels
    Executable: /nix/store/d61035hhb96s8mmwcaz5basfgxwzd08q-megapixels-2.1.0/bin/.megapixels-wrapped
 Control Group: /user.slice/user-1002.slice/user@1002.service/app.slice/app-org.kde.konsole-1144931.scope/tab(1199688).scope
          Unit: user@1002.service
     User Unit: app-org.kde.konsole-1144931.scope
         Slice: user-1002.slice
     Owner UID: 1002 (user)
       Boot ID: 28b7f2e15d0041e8acf9dfd4804a8195
    Machine ID: da46997997df4405b979152f4b4eb448
      Hostname: PC
       Storage: /var/lib/systemd/coredump/core.\x2emegapixels-wra.1002.28b7f2e15d0041e8acf9dfd4804a8195.1199857.1784762183000000.zst (present)
  Size on Disk: 5M
       Message: Process 1199857 (.megapixels-wra) of user 1002 dumped core.
                
                Module libGLESv2.so.2 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libgbm.so.1 without build-id.
                Module libdisplay-info.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libdconfsettings.so without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libGL.so.1 without build-id.
                Module libv4lconvert.so.0 without build-id.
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
                Module libunwind.so.8 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb.so.1 without build-id.
                Module libconfig.so.15 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5X11Extras.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libv4l2.so.0 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libcups.so.2 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libtiff.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libgraphene-1.0.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libdng.so.1 without build-id.
                Module libmegapixels.so.1 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libzbar.so.0 without build-id.
                Module libfeedback-0.0.so.0 without build-id.
                Module .megapixels-wrapped without build-id.
                Stack trace of thread 1199865:
                #0  0x0000564dd2b79faa update_state (.megapixels-wrapped + 0x13faa)
                #1  0x0000564dd2b79031 invoke_impl (.megapixels-wrapped + 0x13031)
                #2  0x000070cde18febe9 g_idle_dispatch (libglib-2.0.so.0 + 0x60be9)
                #3  0x000070cde1900c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #4  0x000070cde1904218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                #5  0x000070cde1904d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x0000564dd2b7904d thread_main_loop (.megapixels-wrapped + 0x1304d)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199858:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde1938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000070cde18c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000070cde1938ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199859:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000070cde0f17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000070cde1904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000070cde1904adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x000070cde1904b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199857:
                #0  0x000070cd5bd6a7bb _ZN12_GLOBAL__N_115builtin_builder7new_sigEPK9glsl_typePFbPK22_mesa_glsl_parse_stateEiz (libgallium-26.1.5.so + 0x56a7bb)
                #1  0x000070cd5bd7976a _ZN12_GLOBAL__N_115builtin_builder16_image_prototypeEPK9glsl_typejj (libgallium-26.1.5.so + 0x57976a)
                #2  0x000070cd5bd756f2 _ZN12_GLOBAL__N_115builtin_builder18add_image_functionEPKcS2_MS0_FP21ir_function_signaturePK9glsl_typejjEjj15ir_intrinsic_id.constprop.0 (libgallium-26.1.5.so + 0x5756f2)
                #3  0x000070cd5bd75d81 _ZN12_GLOBAL__N_115builtin_builder19add_image_functionsEb.constprop.0 (libgallium-26.1.5.so + 0x575d81)
                #4  0x000070cd5bd7f12a _ZN12_GLOBAL__N_115builtin_builder17create_intrinsicsEv.constprop.0 (libgallium-26.1.5.so + 0x57f12a)
                #5  0x000070cd5bdab6fb _mesa_glsl_builtin_functions_init_or_ref (libgallium-26.1.5.so + 0x5ab6fb)
                #6  0x000070cd5bce426f _mesa_compile_shader (libgallium-26.1.5.so + 0x4e426f)
                #7  0x0000564dd2b72923 gl_util_load_shader (.megapixels-wrapped + 0xc923)
                #8  0x0000564dd2b77870 preview_realize (.megapixels-wrapped + 0x11870)
                #9  0x000070cde27101bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
                #10 0x000070cde272614a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                #11 0x000070cde2727bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                #12 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #13 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #14 0x000070cde1d58537 gtk_widget_realize (libgtk-4.so.1 + 0x358537)
                #15 0x000070cde1d58718 gtk_widget_map (libgtk-4.so.1 + 0x358718)
                #16 0x000070cde1d587c9 gtk_widget_real_map (libgtk-4.so.1 + 0x3587c9)
                #17 0x000070cde271036a _g_closure_invoke_va (libgobject-2.0.so.0 + 0x1836a)
                #18 0x000070cde2727d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #19 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #20 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #21 0x000070cde1d5868e gtk_widget_map (libgtk-4.so.1 + 0x35868e)
                #22 0x000070cde1d587c9 gtk_widget_real_map (libgtk-4.so.1 + 0x3587c9)
                #23 0x000070cde271036a _g_closure_invoke_va (libgobject-2.0.so.0 + 0x1836a)
                #24 0x000070cde2727d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #25 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #26 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #27 0x000070cde1d5868e gtk_widget_map (libgtk-4.so.1 + 0x35868e)
                #28 0x000070cde1d587c9 gtk_widget_real_map (libgtk-4.so.1 + 0x3587c9)
                #29 0x000070cde1d6defa gtk_window_map (libgtk-4.so.1 + 0x36defa)
                #30 0x000070cde2710446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
                #31 0x000070cde2727d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #32 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #33 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #34 0x000070cde1d5868e gtk_widget_map (libgtk-4.so.1 + 0x35868e)
                #35 0x000070cde1d6d9f6 gtk_window_show (libgtk-4.so.1 + 0x36d9f6)
                #36 0x000070cde2710446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
                #37 0x000070cde2727d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #38 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #39 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #40 0x000070cde1d4dc64 gtk_widget_show (libgtk-4.so.1 + 0x34dc64)
                #41 0x0000564dd2b78b6d activate (.megapixels-wrapped + 0x12b6d)
                #42 0x000070cde27101bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
                #43 0x000070cde272614a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                #44 0x000070cde2727bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                #45 0x000070cde272d804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #46 0x000070cde272d8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #47 0x000070cde17005b6 g_application_activate (libgio-2.0.so.0 + 0x1005b6)
                #48 0x000070cde1700a20 g_application_real_local_command_line (libgio-2.0.so.0 + 0x100a20)
                #49 0x000070cde1700be1 g_application_run (libgio-2.0.so.0 + 0x100be1)
                #50 0x0000564dd2b706bb main (.megapixels-wrapped + 0xa6bb)
                #51 0x000070cde0e2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #52 0x000070cde0e2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #53 0x0000564dd2b70795 _start (.megapixels-wrapped + 0xa795)
                
                Stack trace of thread 1199860:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000070cde0f17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000070cde1904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000070cde1904d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x000070cde1743a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199868:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199867:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000070cde0f17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000070cde1904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000070cde1904d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x0000564dd2b7904d thread_main_loop (.megapixels-wrapped + 0x1304d)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199880:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199881:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199861:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde1938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000070cde18c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000070cde18c85a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x000070cde076e9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199869:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199871:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199889:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199878:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199882:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199899:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199875:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde1938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000070cde18c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000070cde18c85a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x000070cde076e9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199891:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199864:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000070cde0f17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000070cde1904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000070cde1904adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x000070cddab8386d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199893:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199898:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199879:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199873:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199890:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199863:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199874:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199876:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199895:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199884:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd69701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x000070cd696e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x000070cd69701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199866:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000070cde0f17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000070cde1904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000070cde1904d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x0000564dd2b7904d thread_main_loop (.megapixels-wrapped + 0x1304d)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199888:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199872:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199894:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199892:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd5bf47b09 cnd_wait (libgallium-26.1.5.so + 0x747b09)
                #5  0x000070cd5befa7dc util_queue_thread_func (libgallium-26.1.5.so + 0x6fa7dc)
                #6  0x000070cd5bf47a38 impl_thrd_routine (libgallium-26.1.5.so + 0x747a38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199877:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199870:
                #0  0x000070cde0f2320d syscall (libc.so.6 + 0x12320d)
                #1  0x000070cde193897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000070cde18c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000070cde1939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000070cde1938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 1199883:
                #0  0x000070cde0ea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000070cde0e9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000070cde0e9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000070cde0e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000070cd69701bd9 cnd_wait (libvulkan_intel.so + 0x501bd9)
                #5  0x000070cd696e36ac util_queue_thread_func (libvulkan_intel.so + 0x4e36ac)
                #6  0x000070cd69701b38 impl_thrd_routine (libvulkan_intel.so + 0x501b38)
                #7  0x000070cde0e9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000070cde0f2563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
snapshot in another message, Github...

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260718.61b7c44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/d1qrs4cfnhmkhkripp32pyn64c8ldjzq-source`

### Notify maintainers

megapixels: @dotlambda @Luflosi
snapshot: @jtojnar @bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544715
