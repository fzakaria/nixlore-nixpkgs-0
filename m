From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Thu, 05 Mar 2026 13:26:51 +0000
Message-ID: <496822.c4005053866@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4005053866
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
coredumpctl debug 44987                                                                                                                                420ms  Thu 05 Mar 2026 03:23:37 PM EET
           PID: 44987 (.hass-wrapped)
           UID: 286 (hass)
           GID: 286 (hass)
        Signal: 4 (ILL)
     Timestamp: Thu 2026-03-05 15:22:00 EET (1min 52s ago)
  Command Line: /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13 /nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/bin/.hass-wrapped --skip-pip --config /var/lib/hass
    Executable: /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13
 Control Group: /system.slice/home-assistant.service
          Unit: home-assistant.service
         Slice: system.slice
       Boot ID: 879c1ded0fcf4b869e740f9d04564431
    Machine ID: 7a255c82a9774e1cbc445d8c60a080c4
      Hostname: local
       Storage: /var/lib/systemd/coredump/core.\x2ehass-wrapped.286.879c1ded0fcf4b869e740f9d04564431.44987.1772716920000000.zst (present)
  Size on Disk: 33.9M
       Message: Process 44987 (.hass-wrapped) of user 286 dumped core.
                
                Module libgomp.so.1 without build-id.
                Module libgfortran.so.5 without build-id.
                Module libblas.so.3 without build-id.
                Module _multiarray_umath.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _audioop.abi3.so without build-id.
                Module speex_noise_cpp.abi3.so without build-id.
                Module micro_vad_cpp.cpython-313-x86_64-linux-gnu.so without build-id.
                Module ipaddress.cpython-313-x86_64-linux-gnu.so without build-id.
                Module igzip_lib.cpython-313-x86_64-linux-gnu.so without build-id.
                Module isal_zlib.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libisal.so.2 without build-id.
                Module _isal.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libimagequant.so.0.4 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libtiff.so.6 without build-id.
                Module _imaging.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _fnv_impl.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _greenlet.cpython-313-x86_64-linux-gnu.so without build-id.
                Module util.cpython-313-x86_64-linux-gnu.so without build-id.
                Module resultproxy.cpython-313-x86_64-linux-gnu.so without build-id.
                Module processors.cpython-313-x86_64-linux-gnu.so without build-id.
                Module immutabledict.cpython-313-x86_64-linux-gnu.so without build-id.
                Module collections.cpython-313-x86_64-linux-gnu.so without build-id.
                Module browser.cpython-313-x86_64-linux-gnu.so without build-id.
                Module record_manager.cpython-313-x86_64-linux-gnu.so without build-id.
                Module query_handler.cpython-313-x86_64-linux-gnu.so without build-id.
                Module multicast_outgoing_queue.cpython-313-x86_64-linux-gnu.so without build-id.
                Module answers.cpython-313-x86_64-linux-gnu.so without build-id.
                Module registry.cpython-313-x86_64-linux-gnu.so without build-id.
                Module ipaddress.cpython-313-x86_64-linux-gnu.so without build-id.
                Module info.cpython-313-x86_64-linux-gnu.so without build-id.
                Module __init__.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _updates.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _history.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _listener.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _record_update.cpython-313-x86_64-linux-gnu.so without build-id.
                Module time.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _dns.cpython-313-x86_64-linux-gnu.so without build-id.
                Module outgoing.cpython-313-x86_64-linux-gnu.so without build-id.
                Module incoming.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _cache.cpython-313-x86_64-linux-gnu.so without build-id.
                Module scanner.cpython-313-x86_64-linux-gnu.so without build-id.
                Module bluez.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _utils_impl.cpython-313-x86_64-linux-gnu.so without build-id.
                Module utils.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _time_impl.cpython-313-x86_64-linux-gnu.so without build-id.
                Module gap.cpython-313-x86_64-linux-gnu.so without build-id.
                Module manager.cpython-313-x86_64-linux-gnu.so without build-id.
                Module base_scanner.cpython-313-x86_64-linux-gnu.so without build-id.
                Module models.cpython-313-x86_64-linux-gnu.so without build-id.
                Module advertisement_tracker.cpython-313-x86_64-linux-gnu.so without build-id.
                Module unmarshaller.cpython-313-x86_64-linux-gnu.so without build-id.
                Module message_reader.cpython-313-x86_64-linux-gnu.so without build-id.
                Module unpack.cpython-313-x86_64-linux-gnu.so without build-id.
                Module address.cpython-313-x86_64-linux-gnu.so without build-id.
                Module service.cpython-313-x86_64-linux-gnu.so without build-id.
                Module message_bus.cpython-313-x86_64-linux-gnu.so without build-id.
                Module marshaller.cpython-313-x86_64-linux-gnu.so without build-id.
                Module signature.cpython-313-x86_64-linux-gnu.so without build-id.
                Module message.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _regex.cpython-313-x86_64-linux-gnu.so without build-id.
                Module md__mypyc.cpython-313-x86_64-linux-gnu.so without build-id.
                Module md.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libexpat.so.1 without build-id.
                Module reference.cpython-313-x86_64-linux-gnu.so without build-id.
                Module constructors.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _frozenlist.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _cares.abi3.so without build-id.
                Module reader_c.cpython-313-x86_64-linux-gnu.so without build-id.
                Module mask.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libllhttp.so.9.3 without build-id.
                Module _http_parser.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _http_writer.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libzstd.so.1 without build-id.
                Module _zstd.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module _brotli.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _lru.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _speedups.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _bcrypt.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _pydantic_core.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _quoting_c.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _multidict.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libstdc++.so.6 without build-id.
                Module _ulid_impl.cpython-313-x86_64-linux-gnu.so without build-id.
                Module orjson.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _helpers_c.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libyaml-0.so.2 without build-id.
                Module _yaml.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libmpdec.so.4 without build-id.
                Module ciso8601.cpython-313-x86_64-linux-gnu.so without build-id.
                Module libffi.so.8 without build-id.
                Module _cffi_backend.cpython-313-x86_64-linux-gnu.so without build-id.
                Module _rust.abi3.so without build-id.
                Module liblzma.so.5 without build-id.
                Module libbz2.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Stack trace of thread 45099:
                #0  0x00007f55e9c9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007f55e9c4265e raise (libc.so.6 + 0x4265e)
                #2  0x00007f55e9c42790 __restore_rt (libc.so.6 + 0x42790)
                #3  0x00007f55b4a2ecb2 _Z41__static_initialization_and_destruction_0v (_multiarray_umath.cpython-313-x86_64-linux-gnu.so + 0x2ecb2)
                #4  0x00007f55ea8224bf call_init (ld-linux-x86-64.so.2 + 0x64bf)
                #5  0x00007f55ea82259d _dl_init (ld-linux-x86-64.so.2 + 0x659d)
                #6  0x00007f55ea81e52d _dl_catch_exception (ld-linux-x86-64.so.2 + 0x252d)
                #7  0x00007f55ea829979 dl_open_worker (ld-linux-x86-64.so.2 + 0xd979)
                #8  0x00007f55ea81e486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #9  0x00007f55ea829dba _dl_open (ld-linux-x86-64.so.2 + 0xddba)
                #10 0x00007f55e9c99b24 dlopen_doit (libc.so.6 + 0x99b24)
                #11 0x00007f55ea81e486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #12 0x00007f55ea81e5d9 _dl_catch_error (ld-linux-x86-64.so.2 + 0x25d9)
                #13 0x00007f55e9c99593 _dlerror_run (libc.so.6 + 0x99593)
                #14 0x00007f55e9c99beb dlopen@GLIBC_2.2.5 (libc.so.6 + 0x99beb)
                #15 0x00007f55ea3ce58f _imp_create_dynamic (libpython3.13.so.1.0 + 0x3ce58f)
                #16 0x00007f55ea18d719 cfunction_vectorcall_FASTCALL (libpython3.13.so.1.0 + 0x18d719)
                #17 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #18 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #19 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #20 0x00007f55ea3464d9 PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x3464d9)
                #21 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #22 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #23 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #24 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #25 0x00007f55ea345aff PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x345aff)
                #26 0x00007f55ea3e1f51 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3e1f51)
                #27 0x00007f55ea3e83d3 PyEval_EvalCode (libpython3.13.so.1.0 + 0x3e83d3)
                #28 0x00007f55ea3fdc09 builtin_exec (libpython3.13.so.1.0 + 0x3fdc09)
                #29 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #30 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #31 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #32 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #33 0x00007f55ea3464d9 PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x3464d9)
                #34 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #35 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #36 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #37 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #38 0x00007f55ea345aff PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x345aff)
                #39 0x00007f55ea3e1f51 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3e1f51)
                #40 0x00007f55ea3e83d3 PyEval_EvalCode (libpython3.13.so.1.0 + 0x3e83d3)
                #41 0x00007f55ea3fdc09 builtin_exec (libpython3.13.so.1.0 + 0x3fdc09)
                #42 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #43 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #44 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #45 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #46 0x00007f55ea3464d9 PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x3464d9)
                #47 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #48 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #49 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #50 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #51 0x00007f55ea3464d9 PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x3464d9)
                #52 0x00007f55ea3e1f51 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3e1f51)
                #53 0x00007f55ea3e83d3 PyEval_EvalCode (libpython3.13.so.1.0 + 0x3e83d3)
                #54 0x00007f55ea3fdc09 builtin_exec (libpython3.13.so.1.0 + 0x3fdc09)
                #55 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                #56 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #57 0x00007f55ea2548df object_vacall (libpython3.13.so.1.0 + 0x2548df)
                #58 0x00007f55ea254b4b PyObject_CallMethodObjArgs (libpython3.13.so.1.0 + 0x254b4b)
                #59 0x00007f55ea3464d9 PyImport_ImportModuleLevelObject (libpython3.13.so.1.0 + 0x3464d9)
                #60 0x00007f55ea3e1f51 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3e1f51)
                #61 0x00007f55ea3e83d3 PyEval_EvalCode (libpython3.13.so.1.0 + 0x3e83d3)
                #62 0x00007f55ea3fdc09 builtin_exec (libpython3.13.so.1.0 + 0x3fdc09)
                #63 0x00007f55ea18cf4c cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.13.so.1.0 + 0x18cf4c)
                
                Stack trace of thread 45093:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45094:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45096:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45097:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45109:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55ea2c635a _PyMutex_LockTimed (libpython3.13.so.1.0 + 0x2c635a)
                #7  0x00007f55ea2d2f71 lock_PyThread_acquire_lock (libpython3.13.so.1.0 + 0x2d2f71)
                #8  0x00007f55ea1e55ab method_vectorcall_VARARGS_KEYWORDS (libpython3.13.so.1.0 + 0x1e55ab)
                #9  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #10 0x00007f55ea3df205 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3df205)
                #11 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #12 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #13 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #14 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #15 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 44987:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f55e9d25935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007f55e9af26d8 select_epoll_poll (select.cpython-313-x86_64-linux-gnu.so + 0x36d8)
                #5  0x00007f55ea3dea88 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3dea88)
                #6  0x00007f55ea3e83d3 PyEval_EvalCode (libpython3.13.so.1.0 + 0x3e83d3)
                #7  0x00007f55ea3ef4bb run_eval_code_obj (libpython3.13.so.1.0 + 0x3ef4bb)
                #8  0x00007f55ea3ef6d7 run_mod (libpython3.13.so.1.0 + 0x3ef6d7)
                #9  0x00007f55ea3f1c8e _PyRun_SimpleFileObject (libpython3.13.so.1.0 + 0x3f1c8e)
                #10 0x00007f55ea3f416e Py_RunMain (libpython3.13.so.1.0 + 0x3f416e)
                #11 0x00007f55e9c2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #12 0x00007f55e9c2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #13 0x00005616bfb4c085 _start (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13 + 0x1085)
                
                Stack trace of thread 45116:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f55e9d25935 epoll_wait (libc.so.6 + 0x125935)
                #4  0x00007f55e6657178 ares_evsys_epoll_wait (_cares.abi3.so + 0x44178)
                #5  0x00007f55e6642ebe ares_event_thread (_cares.abi3.so + 0x2febe)
                #6  0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45117:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea3d6849 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6849)
                #9  0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #10 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #11 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #12 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #13 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #14 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #15 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45090:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45091:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3df205 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3df205)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea3d6174 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d6174)
                #12 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #13 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #14 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #15 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #16 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45095:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45098:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45101:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 45102:
                #0  0x00007f55e9ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f55e9c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f55e9c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f55e9ca6818 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa6818)
                #4  0x00007f55ea1065d9 _PySemaphore_Wait (libpython3.13.so.1.0 + 0x1065d9)
                #5  0x00007f55ea1085d4 _PyParkingLot_Park (libpython3.13.so.1.0 + 0x1085d4)
                #6  0x00007f55e84fda0f _queue_SimpleQueue_get (_queue.cpython-313-x86_64-linux-gnu.so + 0x2a0f)
                #7  0x00007f55ea1e4e70 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.13.so.1.0 + 0x1e4e70)
                #8  0x00007f55ea18a34a PyObject_Vectorcall (libpython3.13.so.1.0 + 0x18a34a)
                #9  0x00007f55ea3d8f4e _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3d8f4e)
                #10 0x00007f55ea276b7b method_vectorcall (libpython3.13.so.1.0 + 0x276b7b)
                #11 0x00007f55ea2f7796 thread_run (libpython3.13.so.1.0 + 0x2f7796)
                #12 0x00007f55ea0a14ba pythread_wrapper (libpython3.13.so.1.0 + 0xa14ba)
                #13 0x00007f55e9c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f55e9d25404 __clone (libc.so.6 + 0x125404)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 17.1
Copyright (C) 2025 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13...
(No debugging symbols found in /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
[New LWP 45099]
[New LWP 45093]
[New LWP 45094]
[New LWP 45096]
[New LWP 45097]
[New LWP 45109]
[New LWP 44987]
[New LWP 45116]
[New LWP 45117]
[New LWP 45090]
[New LWP 45091]
[New LWP 45095]
[New LWP 45098]
[New LWP 45101]
[New LWP 45102]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libthread_db.so.1".
Core was generated by `/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/bin/.hass-wrapped /nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/bin/.hass-wrapped --skip-pip --config /var/lib/hass'.
Program terminated with signal SIGILL, Illegal instruction.
#0  0x00007f55e9c9fdcc in __pthread_kill_implementation () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
[Current thread is 1 (Thread 0x7f55d97fa6c0 (LWP 45099))]
(gdb) threads apply all bt full
❌ Undefined command: "threads".  Try "help".
(gdb) apply all bt full
❌ Undefined command: "apply".  Try "help".
(gdb) help
List of classes of commands:

aliases -- User-defined aliases of other commands.
breakpoints -- Making program stop at certain points.
data -- Examining data.
files -- Specifying and examining files.
internals -- Maintenance commands.
obscure -- Obscure features.
running -- Running the program.
stack -- Examining the stack.
status -- Status inquiries.
support -- Support facilities.
text-user-interface -- TUI is the GDB text based interface.
tracepoints -- Tracing of program execution without stopping the program.
user-defined -- User-defined commands.

Type "help" followed by a class name for a list of commands in that class.
Type "help all" for the list of all commands.
Type "help" followed by command name for full documentation.
Type "apropos word" to search for commands related to "word".
Type "apropos -v word" for full documentation of commands related to "word".
Command name abbreviations are allowed if unambiguous.
(gdb) stack
❌ Undefined command: "stack".  Try "help".
(gdb) help stack
Examining the stack.
The stack is made up of stack frames.  Gdb assigns numbers to stack frames
counting from zero for the innermost (currently executing) frame.

At any time gdb identifies one frame as the "selected" frame.
Variable lookups are done with respect to the selected frame.
When the program being debugged stops, gdb selects the innermost frame.
The commands below can be used to select other frames by number or address.

List of commands:

backtrace, where, bt -- Print backtrace of all stack frames, or innermost COUNT frames.
down, dow, do -- Select and print stack frame called by this one.
faas -- Apply a command to all frames (ignoring errors and empty output).
frame, f -- Select and print a stack frame.
frame address -- Select and print a stack frame by stack address.
frame apply -- Apply a command to a number of frames.
frame apply all -- Apply a command to all frames.
frame apply level -- Apply a command to a list of frames.
frame function -- Select and print a stack frame by function name.
frame level -- Select and print a stack frame by level.
frame view -- View a stack frame that might be outside the current backtrace.
return -- Make selected stack frame return to its caller.
select-frame -- Select a stack frame without printing anything.
select-frame address -- Select a stack frame by stack address.
select-frame function -- Select a stack frame by function name.
select-frame level -- Select a stack frame by level.
select-frame view -- Select a stack frame that might be outside the current backtrace.
up -- Select and print stack frame that called this one.

Type "help" followed by command name for full documentation.
Type "apropos word" to search for commands related to "word".
Type "apropos -v word" for full documentation of commands related to "word".
Command name abbreviations are allowed if unambiguous.
(gdb) bt full
#0  0x00007f55e9c9fdcc in __pthread_kill_implementation () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#1  0x00007f55e9c4265e in raise () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#2  <signal handler called>
No symbol table info available.
#3  0x00007f55b4a2ecb2 in __static_initialization_and_destruction_0() () from /nix/store/3zydgxpc2gixvxwy77by5v1w8wvvmi9j-python3.13-numpy-2.4.2/lib/python3.13/site-packages/numpy/_core/_multiarray_umath.cpython-313-x86_64-linux-gnu.so
No symbol table info available.
#4  0x00007f55ea8224bf in call_init () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#5  0x00007f55ea82259d in _dl_init () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#6  0x00007f55ea81e52d in _dl_catch_exception () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#7  0x00007f55ea829979 in dl_open_worker () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#8  0x00007f55ea81e486 in _dl_catch_exception () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#9  0x00007f55ea829dba in _dl_open () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#10 0x00007f55e9c99b24 in dlopen_doit () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#11 0x00007f55ea81e486 in _dl_catch_exception () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#12 0x00007f55ea81e5d9 in _dl_catch_error () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2
No symbol table info available.
#13 0x00007f55e9c99593 in _dlerror_run () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#14 0x00007f55e9c99beb in dlopen@GLIBC_2.2.5 () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#15 0x00007f55ea3ce58f in _imp_create_dynamic () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#16 0x00007f55ea18d719 in cfunction_vectorcall_FASTCALL () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#17 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#18 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#19 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#20 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#21 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#22 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#23 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#24 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#25 0x00007f55ea345aff in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#26 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#27 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
--Type <RET> for more, q to quit, c to continue without paging--c
No symbol table info available.
#28 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#29 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#30 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#31 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#32 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#33 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#34 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#35 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#36 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#37 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#38 0x00007f55ea345aff in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#39 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#40 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#41 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#42 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#43 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#44 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#45 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#46 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#47 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#48 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#49 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#50 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#51 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#52 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#53 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#54 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#55 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#56 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#57 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#58 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#59 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#60 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#61 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#62 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#63 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#64 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#65 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#66 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#67 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#68 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#69 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#70 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#71 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#72 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#73 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#74 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#75 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#76 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#77 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#78 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#79 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#80 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#81 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#82 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#83 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#84 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#85 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#86 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#87 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#88 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#89 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#90 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#91 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#92 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#93 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#94 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#95 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#96 0x00007f55ea345aff in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#97 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#98 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#99 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#100 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#101 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#102 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#103 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#104 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#105 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#106 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#107 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#108 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#109 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#110 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#111 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#112 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#113 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#114 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#115 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#116 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#117 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#118 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#119 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#120 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#121 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#122 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#123 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#124 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#125 0x00007f55ea345aff in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#126 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#127 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#128 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#129 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#130 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#131 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#132 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#133 0x00007f55ea3464d9 in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#134 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#135 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#136 0x00007f55ea2548df in object_vacall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#137 0x00007f55ea254b4b in PyObject_CallMethodObjArgs () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#138 0x00007f55ea345aff in PyImport_ImportModuleLevelObject () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#139 0x00007f55ea3e1f51 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#140 0x00007f55ea3e83d3 in PyEval_EvalCode () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#141 0x00007f55ea3fdc09 in builtin_exec () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#142 0x00007f55ea18cf4c in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#143 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#144 0x00007f55ea276a3e in method_vectorcall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#145 0x00007f55ea3d6174 in _PyEval_EvalFrameDefault () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#146 0x00007f55ea276b7b in method_vectorcall () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#147 0x00007f55ea2f7796 in thread_run () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#148 0x00007f55ea0a14ba in pythread_wrapper () from /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/libpython3.13.so.1.0
No symbol table info available.
#149 0x00007f55e9c9dd53 in start_thread () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
#150 0x00007f55e9d25404 in clone () from /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6
No symbol table info available.
```
Seems like the gdb command you mentioned is not available, but this is what I got.
