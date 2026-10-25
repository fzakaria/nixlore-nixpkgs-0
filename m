From: "Zragnyyl" <Zragnyyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rog control center fails to open
Date: Sun, 25 Oct 2026 19:25:30 +0000
Message-ID: <578951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578951
X-GitHub-Login: Zragnyyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

rog control center doesnt open

### Steps to reproduce

i dont know gng

### Minimal reproducer

```nix

```

### Expected behaviour

rog control center opens

### Screenshots

_No response_

### Relevant log output

```console
PID: 45693 (rog-control-cen)
           UID: 1000 (zrag)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Sun 2026-10-25 13:08:04 CST (6s ago)
  Command Line: /run/current-system/sw/bin/rog-control-center
    Executable: /nix/store/b27z2b82qxsnn7m8g8zm1s8yh80nws7n-asusctl-6.3.7/bin/rog-control-center
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-rog\x2dcontrol\x2dcenter@8cff6c6d59e94a63a062db5544507132.service
          Unit: user@1000.service
     User Unit: app-rog\x2dcontrol\x2dcenter@8cff6c6d59e94a63a062db5544507132.service
         Slice: user-1000.slice
     Owner UID: 1000 (zrag)
       Boot ID: dfea986336a1490dbbb3c60acb25f6dd
    Machine ID: a39b545abb984070bfe09b78262fdcbc
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.rog-control-cen.1000.dfea986336a1490dbbb3c60acb25f6dd.45693.1792955284000000.zst (present)
  Size on Disk: 285.9K
       Message: Process 45693 (rog-control-cen) of user 1000 dumped core.
                
                Module libbrotlicommon.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libEGL.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module rog-control-center without build-id.
                Stack trace of thread 45693:
                #0  0x000074669d89fe0c __pthread_kill_implementation (libc.so.6 + 0x9fe0c)
                #1  0x000074669d84255e raise (libc.so.6 + 0x4255e)
                #2  0x000074669d829350 abort (libc.so.6 + 0x29350)
                #3  0x00005dfd5df694ea _RNvNtNtNtCsjk69aaednnH_3std3sys3pal4unix14abort_internal (rog-control-center + 0x1394ea)
                #4  0x00005dfd5df6e2c9 _RNvNtCsjk69aaednnH_3std7process5abort (rog-control-center + 0x13e2c9)
                #5  0x00005dfd5df695a9 _RNvCsiD4PkyReZVB_7___rustc12___rust_abort (rog-control-center + 0x1395a9)
                #6  0x00005dfd5df4b6a9 _RNvCsiD4PkyReZVB_7___rustc18___rust_start_panic (rog-control-center + 0x11b6a9)
                #7  0x00005dfd5df69549 _RNvCsiD4PkyReZVB_7___rustc10rust_panic (rog-control-center + 0x139549)
                #8  0x00005dfd5eb52b3f _RNvNtCsjk69aaednnH_3std9panicking15panic_with_hook (rog-control-center + 0xd22b3f)
                #9  0x00005dfd5eb53a97 _RNCNvNtCsjk69aaednnH_3std9panicking13panic_handler0B5_ (rog-control-center + 0xd23a97)
                #10 0x00005dfd5eb53a49 _RINvNtNtCsjk69aaednnH_3std3sys9backtrace26___rust_end_short_backtraceNCNvNtB6_9panicking13panic_handler0zEB6_ (rog-control-center + 0xd23a49)
                #11 0x00005dfd5eb53f1c _RNvCsiD4PkyReZVB_7___rustc17rust_begin_unwind (rog-control-center + 0xd23f1c)
                #12 0x00005dfd5df3308b _RNvNtCs4uthzyWeO2a_4core9panicking9panic_fmt (rog-control-center + 0x10308b)
                #13 0x00005dfd5df32ed1 _RNvNtCs4uthzyWeO2a_4core6result13unwrap_failed (rog-control-center + 0x102ed1)
                #14 0x00005dfd5e9bd205 _ZN18rog_control_center4main28_$u7b$$u7b$closure$u7d$$u7d$17hb912bad46cff732aE (rog-control-center + 0xb8d205)
                #15 0x00005dfd5e9fd36c _ZN18rog_control_center4main17h9444568c64c25c2fE (rog-control-center + 0xbcd36c)
                #16 0x00005dfd5e9f7533 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hb0d248dffcdc93c6E (rog-control-center + 0xbc7533)
                #17 0x00005dfd5ea03891 main (rog-control-center + 0xbd3891)
                #18 0x000074669d82b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #19 0x000074669d82b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #20 0x00005dfd5df83b05 _start (rog-control-center + 0x153b05)
                
                Stack trace of thread 45695:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45696:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45694:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45699:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45697:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45701:
                #0  0x000074669d8a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                #1  0x000074669d89a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                #2  0x000074669d89a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                #3  0x000074669d925bb5 epoll_wait (libc.so.6 + 0x125bb5)
                #4  0x00005dfd5ec7652c _ZN5tokio7runtime2io6driver6Driver4turn17hd09ddd324f9987f5E (rog-control-center + 0xe4652c)
                #5  0x00005dfd5ec7a22d _ZN5tokio7runtime4time6Driver13park_internal17h1cd9dc5559fb7db2E (rog-control-center + 0xe4a22d)
                #6  0x00005dfd5ec6f7cd _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f7cd)
                #7  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #8  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #9  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #10 0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #11 0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #12 0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45702:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45704:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45700:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45703:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45698:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45710:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d5db _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (rog-control-center + 0xd3d5db)
                #2  0x00005dfd5dfce108 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4a52ebce9f2db519E (rog-control-center + 0x19e108)
                #3  0x00005dfd5dfcde80 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h2573d1a67fb06a27E (rog-control-center + 0x19de80)
                #4  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #5  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #6  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45707:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45706:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45705:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45713:
                #0  0x00005dfd5ee3fba7 _ZN4zbus10connection6socket4unix151_$LT$impl$u20$zbus..connection..socket..WriteHalf$u20$for$u20$alloc..sync..Arc$LT$async_io..Async$LT$std..os..unix..net..stream..UnixStream$GT$$GT$$GT$7sendmsg28_$u7b$$u7b$closure$u7d$$u7d$17h78de1f4c182c3f5cE (rog-control-center + 0x100fba7)
                #1  0x00005dfd5ee441d5 _ZN4zbus10connection6socket9WriteHalf12send_message28_$u7b$$u7b$closure$u7d$$u7d$17hb1021e05cf0d2a55E (rog-control-center + 0x10141d5)
                #2  0x00005dfd5edfa9d0 _ZN4zbus10connection10Connection4send28_$u7b$$u7b$closure$u7d$$u7d$17ha7092b85763904c7E.80300 (rog-control-center + 0xfca9d0)
                #3  0x00005dfd5edf8c32 _ZN4zbus10connection10Connection12remove_match28_$u7b$$u7b$closure$u7d$$u7d$17hc4c51b6c3167550eE (rog-control-center + 0xfc8c32)
                #4  0x00005dfd5ee3acb5 _ZN101_$LT$async_executor..AsyncCallOnDrop$LT$Fut$C$Cleanup$GT$$u20$as$u20$core..future..future..Future$GT$4poll17h01aaa8a1fb1aa93bE (rog-control-center + 0x100acb5)
                #5  0x00005dfd5ee0e69a _ZN10async_task3raw28RawTask$LT$F$C$T$C$S$C$M$GT$3run17h5f2ad6d7b813e35bE (rog-control-center + 0xfde69a)
                #6  0x00005dfd5ee583bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h6cee6840efb1f4feE (rog-control-center + 0x10283bd)
                #7  0x00005dfd5ee8cd00 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd6d20fa62e7b630cE (rog-control-center + 0x105cd00)
                #8  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #9  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #10 0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45711:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d5db _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (rog-control-center + 0xd3d5db)
                #2  0x00005dfd5e37d53e _ZN7parking5Inner4park17h9d523684997e6d33E (rog-control-center + 0x54d53e)
                #3  0x00005dfd5dfc67de _ZN8async_io6driver9main_loop17h9e7680f1fea3c303E (rog-control-center + 0x1967de)
                #4  0x00005dfd5dfc6096 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hc6f9b8212ed84230E (rog-control-center + 0x196096)
                #5  0x00005dfd5dfc7bb9 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbf08f5b4fffaa9d4E (rog-control-center + 0x197bb9)
                #6  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #7  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #8  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45708:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                
                Stack trace of thread 45709:
                #0  0x000074669d92348d syscall (libc.so.6 + 0x12348d)
                #1  0x00005dfd5eb6d6c5 _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (rog-control-center + 0xd3d6c5)
                #2  0x00005dfd5ec7171b _ZN5tokio7runtime9scheduler12multi_thread4park5Inner12park_condvar17hb64d95c5eac77596E (rog-control-center + 0xe4171b)
                #3  0x00005dfd5ec6f66d _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h264fc2f15ddc4e0bE (rog-control-center + 0xe3f66d)
                #4  0x00005dfd5ec74e92 _ZN5tokio7runtime4task3raw4poll17h9a115f797987a0cbE (rog-control-center + 0xe44e92)
                #5  0x00005dfd5ec6e2bd _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0afd4cdd2db7a94eE (rog-control-center + 0xe3e2bd)
                #6  0x00005dfd5ec734ad _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17had581816dff23f17E (rog-control-center + 0xe434ad)
                #7  0x00005dfd5eb5a19e _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (rog-control-center + 0xd2a19e)
                #8  0x000074669d89dd93 start_thread (libc.so.6 + 0x9dd93)
                #9  0x000074669d9258bc __clone3 (libc.so.6 + 0x1258bc)
                ELF object binary architecture: AMD x86-64
```

### Additional context

i dont use flakes
dude i dont know

### System metadata

im too tired to do it just look at my other post and youll see the info there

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578951
