From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: folly (and thus watchman) on darwin
Date: Sat, 23 May 2026 20:49:07 +0000
Message-ID: <523460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523460
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build `watchman` or `folly`.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

 https://hydra.nixos.org/build/329277450

### Relevant log output

(see also hydra for a full versin)
```console
nc_scoped_event_base_thread_test.dir/folly/io/async/test/ScopedEventBaseThreadTest.cpp.o
folly> [682/1312] Building CXX object CMakeFiles/io_async_hh_wheel_timer_test.dir/folly/io/async/test/HHWheelTimerTest.cpp.o
folly> [683/1312] Building CXX object CMakeFiles/lang_align_test.dir/folly/lang/test/AlignTest.cpp.o
folly> [684/1312] Building CXX object CMakeFiles/io_async_notification_queue_test.dir/folly/io/async/test/NotificationQueueTest.cpp.o
folly> [685/1312] Building CXX object CMakeFiles/io_async_ssl_ssl_errors_test.dir/folly/io/async/ssl/test/SSLErrorsTest.cpp.o
folly> [686/1312] Building CXX object CMakeFiles/lang_aligned_test.dir/folly/lang/test/AlignedTest.cpp.o
folly> [687/1312] Building CXX object CMakeFiles/lang_badge_test.dir/folly/lang/test/BadgeTest.cpp.o
folly> [688/1312] Building CXX object CMakeFiles/lang_cast_test.dir/folly/lang/test/CastTest.cpp.o
folly> [689/1312] Building CXX object CMakeFiles/io_async_request_context_test.dir/folly/io/async/test/RequestContextTest.cpp.o
folly> [690/1312] Building CXX object CMakeFiles/lang_c_string_test.dir/folly/lang/test/CStringTest.cpp.o
folly> [691/1312] Building CXX object CMakeFiles/lang_extern_test.dir/folly/lang/test/ExternTest.cpp.o
folly> [692/1312] Building CXX object CMakeFiles/io_async_write_chain_async_transport_wrapper_test.dir/folly/io/async/test/WriteChainAsyncTransportWrapperTest.cpp.o
folly> [693/1312] Building CXX object CMakeFiles/lang_checked_math_test.dir/folly/lang/test/CheckedMathTest.cpp.o
folly> [694/1312] Building CXX object CMakeFiles/lang_pretty_test.dir/folly/lang/test/PrettyTest.cpp.o
folly> [695/1312] Building CXX object CMakeFiles/io_async_ssl_session_test.dir/folly/io/async/test/SSLSessionTest.cpp.o
folly> [696/1312] Building CXX object CMakeFiles/lang_ordering_test.dir/folly/lang/test/OrderingTest.cpp.o
folly> [697/1312] Building CXX object CMakeFiles/lang_exception_test.dir/folly/lang/test/ExceptionTest.cpp.o
folly> [698/1312] Building CXX object CMakeFiles/lang_bits_class_test.dir/folly/lang/test/BitsClassTest.cpp.o
folly> [699/1312] Building CXX object CMakeFiles/lang_propagate_const_test.dir/folly/lang/test/PropagateConstTest.cpp.o
folly> [700/1312] Building CXX object CMakeFiles/lang_r_value_reference_wrapper_test.dir/folly/lang/test/RValueReferenceWrapperTest.cpp.o
folly> [701/1312] Building CXX object CMakeFiles/lang_switch_test.dir/folly/lang/test/SwitchTest.cpp.o
folly> [702/1312] Building CXX object CMakeFiles/lang_safe_assert_test.dir/folly/lang/test/SafeAssertTest.cpp.o
folly> [703/1312] Building CXX object CMakeFiles/lang_type_info_test.dir/folly/lang/test/TypeInfoTest.cpp.o
folly> [704/1312] Building CXX object CMakeFiles/memory_mallctl_helper_test.dir/folly/memory/test/MallctlHelperTest.cpp.o
folly> [705/1312] Building CXX object CMakeFiles/memory_reentrant_allocator_test.dir/folly/memory/test/ReentrantAllocatorTest.cpp.o
folly> [706/1312] Building CXX object CMakeFiles/lang_bits_test.dir/folly/lang/test/BitsTest.cpp.o
folly> [707/1312] Building CXX object CMakeFiles/memory_shared_from_this_ptr_test.dir/folly/memory/test/shared_from_this_ptr_test.cpp.o
folly> [708/1312] Building CXX object CMakeFiles/lang_to_ascii_test.dir/folly/lang/test/ToAsciiTest.cpp.o
folly> [709/1312] Building CXX object CMakeFiles/net_detail_socket_file_descriptor_map_test.dir/folly/net/detail/test/SocketFileDescriptorMapTest.cpp.o
folly> [710/1312] Building CXX object CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o
folly> FAILED: [code=1] CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o
folly> /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CHRONO_DYN_LINK -DBOOST_CHRONO_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DFMT_SHARED -DFOLLY_XLOG_STRIP_PREFIXES=\"/nix/var/nix/builds/nix-55368-2826348235/source:/nix/var/nix/builds/nix-55368-2826348235/source/build\" -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GFLAGS -DGLOG_USE_GLOG_EXPORT -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -D_GNU_SOURCE -D_REENTRANT -I/nix/var/nix/builds/nix-55368-2826348235/source -I/nix/var/nix/builds/nix-55368-2826348235/source/build -I/nix/store/h67qgy4hp6720152dn1nlqyaby2jsrix-libiberty-15.2.0-dev/include/libiberty -O3 -DNDEBUG -g -Wall -Wextra -O3 -std=gnu++20 -arch arm64 -isysroot /nix/store/0p9q77zfnr32pmql2j2qb1had4wkq06m-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -g -finput-charset=UTF-8 -fsigned-char -Wall -Wno-deprecated -Wno-deprecated-declarations -Wno-sign-compare -Wno-unused -Wuninitialized -Wunused-label -Wunused-result -Wno-noexcept-type -Wno-nullability-completeness -Wno-inconsistent-missing-override -faligned-new -fopenmp -MD -MT CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o -MF CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o.d -o CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o -c /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp
folly> In file included from /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
folly>   351 |   __sanitizer_annotate_contiguous_container(
folly>       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<char>' requested here
folly>   149 |     detail::unsafeVectorSetLargerSize(v, n);
folly>       |             ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<char, void>' requested here
folly>    79 |   folly::resizeWithoutInitialization(target, newSize);
folly>       |          ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<char>>' requested here
folly>   180 |         doResizeWithoutInit(target, valid, j);
folly>       |         ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:290:3: note: in instantiation of function template specialization 'testSimple<std::vector<char>>' requested here
folly>   290 |   testSimple<std::vector<char>>();
folly>       |   ^
folly> In file included from /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
folly>   351 |   __sanitizer_annotate_contiguous_container(
folly>       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<unsigned char>' requested here
folly>   149 |     detail::unsafeVectorSetLargerSize(v, n);
folly>       |             ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<unsigned char, void>' requested here
folly>    79 |   folly::resizeWithoutInitialization(target, newSize);
folly>       |          ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<unsigned char>>' requested here
folly>   180 |         doResizeWithoutInit(target, valid, j);
folly>       |         ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:294:3: note: in instantiation of function template specialization 'testSimple<std::vector<unsigned char>>' requested here
folly>   294 |   testSimple<std::vector<uint8_t>>();
folly>       |   ^
folly> In file included from /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
folly>   351 |   __sanitizer_annotate_contiguous_container(
folly>       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<int>' requested here
folly>   149 |     detail::unsafeVectorSetLargerSize(v, n);
folly>       |             ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<int, void>' requested here
folly>    79 |   folly::resizeWithoutInitialization(target, newSize);
folly>       |          ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<int>>' requested here
folly>   180 |         doResizeWithoutInit(target, valid, j);
folly>       |         ^
folly> /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:298:3: note: in instantiation of function template specialization 'testSimple<std::vector<int>>' requested here
folly>   298 |   testSimple<std::vector<int>>();
folly>       |   ^
folly> 3 errors generated.
folly> [711/1312] Building CXX object CMakeFiles/memory_arena_test.dir/folly/memory/test/ArenaTest.cpp.o
folly> [712/1312] Building CXX object CMakeFiles/portability_constexpr_test.dir/folly/portability/test/ConstexprTest.cpp.o
folly> [713/1312] Building CXX object CMakeFiles/portability_libgen_test.dir/folly/portability/test/LibgenTest.cpp.o
folly> [714/1312] Building CXX object CMakeFiles/portability_pthread_test.dir/folly/portability/test/PThreadTest.cpp.o
folly> [715/1312] Building CXX object CMakeFiles/portability_filesystem_test.dir/folly/portability/test/FilesystemTest.cpp.o
folly> [716/1312] Building CXX object CMakeFiles/memory_thread_cached_arena_test.dir/folly/memory/test/ThreadCachedArenaTest.cpp.o
folly> [717/1312] Building CXX object CMakeFiles/portability_openssl_portability_test.dir/folly/portability/test/OpenSSLPortabilityTest.cpp.o
folly> [718/1312] Building CXX object CMakeFiles/portability_time_test.dir/folly/portability/test/TimeTest.cpp.o
folly> [719/1312] Building CXX object CMakeFiles/lang_to_ascii_benchmark.dir/folly/lang/test/ToAsciiBench.cpp.o
folly> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/z30jd0jdgbyk3sr733mfvj306v01zjip-folly-2026.01.19.00.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2mf48qkdqmawhayr83vddbka50s1c2zk-folly-2026.01.19.00-dev
         /nix/store/5pp1nm6vxwv9z2pgnsr1a78nl6kggb3h-folly-2026.01.19.00
       Last 25 log lines:
       >   351 |   __sanitizer_annotate_contiguous_container(
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<int>' requested here
       >   149 |     detail::unsafeVectorSetLargerSize(v, n);
       >       |             ^
       > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<int, void>' requested here
       >    79 |   folly::resizeWithoutInitialization(target, newSize);
       >       |          ^
       > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<int>>' requested here
       >   180 |         doResizeWithoutInit(target, valid, j);
       >       |         ^
       > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:298:3: note: in instantiation of function template specialization 'testSimple<std::vector<int>>' requested here
       >   298 |   testSimple<std::vector<int>>();
       >       |   ^
       > 3 errors generated.
       > [711/1312] Building CXX object CMakeFiles/memory_arena_test.dir/folly/memory/test/ArenaTest.cpp.o
       > [712/1312] Building CXX object CMakeFiles/portability_constexpr_test.dir/folly/portability/test/ConstexprTest.cpp.o
       > [713/1312] Building CXX object CMakeFiles/portability_libgen_test.dir/folly/portability/test/LibgenTest.cpp.o
       > [714/1312] Building CXX object CMakeFiles/portability_pthread_test.dir/folly/portability/test/PThreadTest.cpp.o
       > [715/1312] Building CXX object CMakeFiles/portability_filesystem_test.dir/folly/portability/test/FilesystemTest.cpp.o
       > [716/1312] Building CXX object CMakeFiles/memory_thread_cached_arena_test.dir/folly/memory/test/ThreadCachedArenaTest.cpp.o
       > [717/1312] Building CXX object CMakeFiles/portability_openssl_portability_test.dir/folly/portability/test/OpenSSLPortabilityTest.cpp.o
       > [718/1312] Building CXX object CMakeFiles/portability_time_test.dir/folly/portability/test/TimeTest.cpp.o
       > [719/1312] Building CXX object CMakeFiles/lang_to_ascii_benchmark.dir/folly/lang/test/ToAsciiBench.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/z30jd0jdgbyk3sr733mfvj306v01zjip-folly-2026.01.19.00.drv
error: Cannot build '/nix/store/gny1hkxsc7xnp7az8rcc7bqssa4i0ry4-edencommon-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pfjj0v73yqw98pp9qfd8mcqmrn94jb60-edencommon-2026.01.19.00
         /nix/store/svzkx46q5nwyf6s71dcqaiwn6wc03if6-edencommon-2026.01.19.00-dev
error: Cannot build '/nix/store/ff3llcdwfapgfa4f3nsm7bjpmhmnq4vy-fb303-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bn1mhi3mbl46kfxbbkw14h54da6dkpzd-fb303-2026.01.19.00
         /nix/store/xrbcbcp76kbrsgkzhh564mmh3icqrx06-fb303-2026.01.19.00-dev
error: Cannot build '/nix/store/n1q0mm49ihlkj3wi6756wcpsz9a5sxp3-fbthrift-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f2fk1iwcpd9r7dvm48hpnk40dvqa8dq2-fbthrift-2026.01.19.00-lib
         /nix/store/mypqjkl2vyrm5kbbzmzmv6ficw5ngmhl-fbthrift-2026.01.19.00
error: Cannot build '/nix/store/dlfjkdaan9l5z1lbldzaa8ncx3n981xs-fizz-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hq08vmc7202rzaj015qc47niw4dapja9-fizz-2026.01.19.00-bin
         /nix/store/ww454nks2ii7jngl4b48kzrvnaj8ip8f-fizz-2026.01.19.00-dev
         /nix/store/x689rj62m1l2yliajjjsq0cn5x4rq79d-fizz-2026.01.19.00
error: Cannot build '/nix/store/99qh62i93cvpn68ixmxkqmz6jxfj4vrm-mvfst-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h8r5bhzp7vvqx19h6ls1as5ab5a04h3z-mvfst-2026.01.19.00
         /nix/store/lpjnry8rv3hy9bdn8yh1rbk2xc7lyd7l-mvfst-2026.01.19.00-bin
         /nix/store/nsrhy2xawj0cpmkdj1cicmmaxyfgrs6y-mvfst-2026.01.19.00-dev
error: Cannot build '/nix/store/73vcbdl63ipyc6d7mkda3n6g9fksvv0a-wangle-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/azp1nqcg51ibpp2bqv7zyjz227k20ai9-wangle-2026.01.19.00
         /nix/store/dvpm79cnp8mk9dc57swjfrnzz10fwis6-wangle-2026.01.19.00-dev
error: Cannot build '/nix/store/gmc9hw8zvip2iz9jjsh9biiryk14qlzd-watchman-2026.01.19.00.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/77k2hwcs19r376vpik3hn3bmkzgwyypc-watchman-2026.01.19.00
error: Build failed due to failed dependency
error: Cannot build '/nix/store/sj9hbazf2y30dd04yvfwinjmw8f66l33-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pkgi4li5psd9pzyc7l6aqf1sxaf2bjlz-home-manager-applications
error: Cannot build '/nix/store/giz4n7fllghb21ay420dx6zl957wjz7h-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k5j3qw4h6mp9x3liwmbxaj22qpfvkrvx-home-manager-fonts
error: Cannot build '/nix/store/ldxvxyzbdg3cm5i45l797bsbr29b1pjv-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lnxspk4i0wjk3rphqf0kca9qwf5f04rw-home-manager-path
error: Cannot build '/nix/store/sb0a7vaj43jzw1pf6qg4drq9w9f9zb36-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p73pndmvgg9pvh3q9aqxmv97gsii38jr-man-paths
error: Cannot build '/nix/store/7yb97wx40b94xpkd86k51jk84cja3s9w-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0f86zmjjfwz8rdqi1jci9iw5wl5qdw29-activation-script
error: Cannot build '/nix/store/fj6811iaw0ijf2ag7yxygy9w6vabl7xq-hm_LibraryFonts.homemanagerfontsversion.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/df00c3knd1q147x1v4xrk8mjzx3cnafj-hm_LibraryFonts.homemanagerfontsversion
error: Cannot build '/nix/store/3k9zsc2vq4nl0xj42ncps8a9dz97vs4n-home-manager-files.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ybx9l7q5vyfn5rra64dngr97rl21gw28-home-manager-files
error: Cannot build '/nix/store/d10dyg3nxw00sr13b56xxm9vknja2mab-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kfrsgk3x3k0abr4vhsx4pjrzgxaq1pfi-home-manager-generation
error: Cannot build '/nix/store/nd8kfm5lpabvcqal0nwi5my3qkb276ki-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/899xnmp78v5yf6vnk55y95na08a36yv8-man-cache
┏━ 18 Errors:
 ⋮
┃        Last 25 log lines:
┃        >   351 |   __sanitizer_annotate_contiguous_container(
┃        >       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
┃        > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'fo…
┃        >   149 |     detail::unsafeVectorSetLargerSize(v, n);
┃        >       |             ^
┃        > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template speciali…
┃        >    79 |   folly::resizeWithoutInitialization(target, newSize);
┃        >       |          ^
┃        > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template speciali…
┃        >   180 |         doResizeWithoutInit(target, valid, j);
┃        >       |         ^
┃        > /nix/var/nix/builds/nix-55368-2826348235/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:298:3: note: in instantiation of function template speciali…
┃        >   298 |   testSimple<std::vector<int>>();
┃        >       |   ^
┃        > 3 errors generated.
┃        > [711/1312] Building CXX object CMakeFiles/memory_arena_test.dir/folly/memory/test/ArenaTest.cpp.o
┃        > [712/1312] Building CXX object CMakeFiles/portability_constexpr_test.dir/folly/portability/test/ConstexprTest.cpp.o
┃        > [713/1312] Building CXX object CMakeFiles/portability_libgen_test.dir/folly/portability/test/LibgenTest.cpp.o
┃        > [714/1312] Building CXX object CMakeFiles/portability_pthread_test.dir/folly/portability/test/PThreadTest.cpp.o
┃        > [715/1312] Building CXX object CMakeFiles/portability_filesystem_test.dir/folly/portability/test/FilesystemTest.cpp.o
┃        > [716/1312] Building CXX object CMakeFiles/memory_thread_cached_arena_test.dir/folly/memory/test/ThreadCachedArenaTest.cpp.o
┃        > [717/1312] Building CXX object CMakeFiles/portability_openssl_portability_test.dir/folly/portability/test/OpenSSLPortabilityTest.cpp.o
┃        > [718/1312] Building CXX object CMakeFiles/portability_time_test.dir/folly/portability/test/TimeTest.cpp.o
┃        > [719/1312] Building CXX object CMakeFiles/lang_to_ascii_benchmark.dir/folly/lang/test/ToAsciiBench.cpp.o
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run:
┃          nix log /nix/store/z30jd0jdgbyk3sr733mfvj306v01zjip-folly-2026.01.19.00.drv
┣━ Dependency Graph:
┃    ┌─ ⏸ home-manager-path waiting for 1 ⏵
┃ ┌─ ⏸ activation-script
┃ │  ┌─ ⏸ home-manager-applications waiting for 1 ⏵
┃ │  │  ┌─ ⏸ home-manager-fonts waiting for 1 ⏵
┃ │  ├─ ⏸ hm_LibraryFonts.homemanagerfontsversion
┃ │  │           ┌─ ⏸ edencommon-2026.01.19.00 waiting for 1 ⏵
┃ │  │           │     ┌─ ⏸ mvfst-2026.01.19.00 waiting for 1 ⏵
┃ │  │           │  ┌─ ⏸ fbthrift-2026.01.19.00
┃ │  │           ├─ ⏸ fb303-2026.01.19.00
┃ │  │           │  ┌─ ⏸ fizz-2026.01.19.00 waiting for 1 ⏵
┃ │  │           ├─ ⏸ wangle-2026.01.19.00
┃ │  │           ├─ ⏵ folly-2026.01.19.00 (buildPhase) ⏱ 4m0s (∅ 7m43s)
┃ │  │        ┌─ ⏸ watchman-2026.01.19.00
┃ │  │     ┌─ ⏸ man-paths
┃ │  │  ┌─ ⏸ man-cache
┃ │  ├─ ⏸ hm_.manpath
┃ ├─ ⏸ home-manager-files
┃ ⏸ home-manager-generation
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 17 │ ⚠ Exited with 18 errors reported by nix at 11:43:09 after 4m5s
Error:
   0: Failed to build Home-Manager configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:879
```
### Additional context

This is different from https://github.com/NixOS/nixpkgs/issues/512186, that failure is intermittent and this new failure happens every time.

This may or may not be related to the build failures for https://github.com/NixOS/nixpkgs/pull/512802.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/4rg99msfmkk9gppakagpgkzcixwg7yxq-source`

### Notify maintainers

@pierreis @emilazy @techknowlogick @lf-

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523460
