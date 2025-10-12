From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron-unwrapped-38.2.2
Date: Sun, 12 Oct 2025 22:17:35 +0000
Message-ID: <451482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451482
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

Hydra build failure(so no steps?)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310015857

### Relevant log output
```console
[14574/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/ssl_config.mojom-shared.o
[14575/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/hash_value.mojom-shared.o
[14576/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/proxy_lookup_client.mojom-shared.o
[14577/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/cookie_encryption_provider.mojom-shared.o
[14578/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/proxy_resolving_socket.mojom-shared.o
[14579/43956] CXX obj/services/network/public/cpp/cpp_base/p2p_param_traits.o
[14580/43956] AR obj/services/network/public/cpp/libshared_storage_support.a
[14581/43956] AR obj/services/network/public/cpp/libstructured_headers_mojom_support.a
[14582/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/socket_broker.mojom-shared.o
FAILED: [code=1] obj/services/network/public/mojom/mojom_shared_cpp_sources/socket_broker.mojom-shared.o 
clang++ -MD -MF obj/services/network/public/mojom/mojom_shared_cpp_sources/socket_broker.mojom-shared.o.d -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -DNO_UNWIND_TABLES -D_GNU_SOURCE -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE -D_LIBCPP_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCXXABI_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCPP_INSTRUMENTED_WITH_ASAN=0 -DCR_LIBCXX_REVISION=adbb4a5210ae2a8a4e27fa6199221156c02a9b1a -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_OZONE=1 -DOFFICIAL_BUILD -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -I../.. -Igen -I../../buildtools/third_party/libc++ -I../../third_party/perfetto/include -Igen/third_party/perfetto/build_config -Igen/third_party/perfetto -I../../net/third_party/quiche/overrides -I../../net/third_party/quiche/src/quiche/common/platform/default -I../../net/third_party/quiche/src -I../../base/allocator/partition_allocator/src -Igen/base/allocator/partition_allocator/src -I../../third_party/abseil-cpp -I../../third_party/boringssl/src/include -I../../third_party/protobuf/src -I../../third_party/ipcz/include -Wall -Wextra -Wimplicit-fallthrough -Wextra-semi -Wunreachable-code-aggressive -Wgnu -Wno-gnu-anonymous-struct -Wno-gnu-conditional-omitted-operand -Wno-gnu-include-next -Wno-gnu-label-as-value -Wno-gnu-redeclared-enum -Wno-gnu-statement-expression -Wno-gnu-zero-variadic-macro-arguments -Wno-zero-length-array -Wthread-safety -Wno-missing-field-initializers -Wno-unused-parameter -Wno-psabi -Wloop-analysis -Wno-unneeded-internal-declaration -Wno-cast-function-type -Wno-thread-safety-reference-return -Wno-nontrivial-memcall -Wshadow -fno-delete-null-pointer-checks -fno-strict-overflow -fno-ident -fno-math-errno -fno-strict-aliasing -fstack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -fPIC -pthread -fcolor-diagnostics -fmerge-all-constants -fno-sized-deallocation -fcrash-diagnostics-dir=../../tools/clang/crashreports -mllvm -instcombine-lower-dbg-declare=0 -ffp-contract=off -Wa,--crel,--allow-experimental-crel -flto=thin -fsplit-lto-unit -mllvm -inlinehint-threshold=360 -fwhole-program-vtables -fcomplete-member-pointers --target=x86_64-unknown-linux-gnu -msse3 -ffile-compilation-dir=. -no-canonical-prefixes -ftrivial-auto-var-init=pattern -O2 -fdata-sections -ffunction-sections -fno-unique-section-names -fno-omit-frame-pointer -g0 -fvisibility=hidden -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wexit-time-destructors -isystem/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include -isystem/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include/glib-2.0 -isystem/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/glib-2.0/include -Wno-invalid-offsetof -Wenum-compare-conditional -Wno-nullability-completeness -std=c++20 -Wno-trigraphs -gsimple-template-names -fno-exceptions -fno-rtti -nostdinc++ -isystem../../third_party/libc++/src/include -isystem../../third_party/libc++abi/src/include -fvisibility-inlines-hidden  -c gen/services/network/public/mojom/socket_broker.mojom-shared.cc -o obj/services/network/public/mojom/mojom_shared_cpp_sources/socket_broker.mojom-shared.o
fatal error: error in backend: IO failure on output stream: No space left on device
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang++ @/build/cc-params.pab50c
1.      <eof> parser at end of file
[14583/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/network_quality_estimator_manager.mojom-shared.o
FAILED: [code=1] obj/services/network/public/mojom/mojom_shared_cpp_sources/network_quality_estimator_manager.mojom-shared.o 
clang++ -MD -MF obj/services/network/public/mojom/mojom_shared_cpp_sources/network_quality_estimator_manager.mojom-shared.o.d -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -DNO_UNWIND_TABLES -D_GNU_SOURCE -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE -D_LIBCPP_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCXXABI_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCPP_INSTRUMENTED_WITH_ASAN=0 -DCR_LIBCXX_REVISION=adbb4a5210ae2a8a4e27fa6199221156c02a9b1a -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_OZONE=1 -DOFFICIAL_BUILD -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -I../.. -Igen -I../../buildtools/third_party/libc++ -I../../third_party/perfetto/include -Igen/third_party/perfetto/build_config -Igen/third_party/perfetto -I../../net/third_party/quiche/overrides -I../../net/third_party/quiche/src/quiche/common/platform/default -I../../net/third_party/quiche/src -I../../base/allocator/partition_allocator/src -Igen/base/allocator/partition_allocator/src -I../../third_party/abseil-cpp -I../../third_party/boringssl/src/include -I../../third_party/protobuf/src -I../../third_party/ipcz/include -Wall -Wextra -Wimplicit-fallthrough -Wextra-semi -Wunreachable-code-aggressive -Wgnu -Wno-gnu-anonymous-struct -Wno-gnu-conditional-omitted-operand -Wno-gnu-include-next -Wno-gnu-label-as-value -Wno-gnu-redeclared-enum -Wno-gnu-statement-expression -Wno-gnu-zero-variadic-macro-arguments -Wno-zero-length-array -Wthread-safety -Wno-missing-field-initializers -Wno-unused-parameter -Wno-psabi -Wloop-analysis -Wno-unneeded-internal-declaration -Wno-cast-function-type -Wno-thread-safety-reference-return -Wno-nontrivial-memcall -Wshadow -fno-delete-null-pointer-checks -fno-strict-overflow -fno-ident -fno-math-errno -fno-strict-aliasing -fstack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -fPIC -pthread -fcolor-diagnostics -fmerge-all-constants -fno-sized-deallocation -fcrash-diagnostics-dir=../../tools/clang/crashreports -mllvm -instcombine-lower-dbg-declare=0 -ffp-contract=off -Wa,--crel,--allow-experimental-crel -flto=thin -fsplit-lto-unit -mllvm -inlinehint-threshold=360 -fwhole-program-vtables -fcomplete-member-pointers --target=x86_64-unknown-linux-gnu -msse3 -ffile-compilation-dir=. -no-canonical-prefixes -ftrivial-auto-var-init=pattern -O2 -fdata-sections -ffunction-sections -fno-unique-section-names -fno-omit-frame-pointer -g0 -fvisibility=hidden -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wexit-time-destructors -isystem/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include -isystem/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include/glib-2.0 -isystem/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/glib-2.0/include -Wno-invalid-offsetof -Wenum-compare-conditional -Wno-nullability-completeness -std=c++20 -Wno-trigraphs -gsimple-template-names -fno-exceptions -fno-rtti -nostdinc++ -isystem../../third_party/libc++/src/include -isystem../../third_party/libc++abi/src/include -fvisibility-inlines-hidden  -c gen/services/network/public/mojom/network_quality_estimator_manager.mojom-shared.cc -o obj/services/network/public/mojom/mojom_shared_cpp_sources/network_quality_estimator_manager.mojom-shared.o
fatal error: error in backend: IO failure on output stream: No space left on device
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang++ @/build/cc-params.grxRBB
1.      <eof> parser at end of file
[14584/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/oblivious_http_request.mojom-shared.o
[14585/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/transferable_directory.mojom-shared.o
[14586/43956] CXX obj/services/network/public/mojom/mojom_ip_address/ip_address.mojom.o
[14587/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/system_dns_resolution.mojom-shared.o
[14588/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/transferable_socket.mojom-shared.o
[14589/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/restricted_udp_socket.mojom-shared.o
[14590/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/udp_socket.mojom-shared.o
[14591/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/tcp_socket.mojom-shared.o
[14592/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/http_cache_backend_file_operations.mojom-shared.o
[14593/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/ct_log_info.mojom-shared.o
[14594/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/network_service.mojom-shared.o
[14595/43956] CXX obj/services/network/public/mojom/mojom_shared_dictionary/shared_dictionary_usage_info_mojom_traits.o
[14596/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/p2p_trusted.mojom-shared.o
[14597/43956] CXX obj/services/network/public/mojom/mojom_shared_dictionary/shared_dictionary_isolation_key_mojom_traits.o
[14598/43956] CXX obj/services/network/public/mojom/mojom_shared_dictionary/shared_dictionary_error.mojom.o
[14599/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/network_context.mojom-shared.o
[14600/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/p2p.mojom-shared.o
[14601/43956] CXX obj/services/network/public/mojom/mojom_unencoded_digest/unencoded_digest.mojom.o
[14602/43956] CXX obj/services/network/public/mojom/mojom_shared_dictionary/shared_dictionary_isolation_key.mojom.o
[14603/43956] CXX obj/services/network/public/mojom/mojom_shared_cpp_sources/url_loader_factory.mojom-shared.o
[14604/43956] CXX obj/services/network/public/mojom/mojom_storage_access_api/storage_access_api.mojom.o
[14605/43956] CXX obj/services/network/public/mojom/mojom_shared_dictionary/shared_dictionary_usage_info.mojom.o
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

System: 	x86_64-linux

(only ran on hydra)

### Notify maintainers

@yayayayaka
@teutat3s
@TomaSajt
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451482
