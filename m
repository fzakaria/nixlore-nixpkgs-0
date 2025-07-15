From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zeek
Date: Tue, 15 Jul 2025 10:02:09 +0000
Message-ID: <425374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425374
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11

### Steps to reproduce

```
nix-shell -p zeek
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 2 derivations will be built:
  /nix/store/lhliw48dr2a9zwi4li04lvzzlq6iy8kw-zeek-broker-6.2.0.drv
  /nix/store/y14mgfiybsmzdbjl1a6g216jpx8v0pc1-zeek-6.2.1.drv
building '/nix/store/lhliw48dr2a9zwi4li04lvzzlq6iy8kw-zeek-broker-6.2.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lwpkwrqrc2i9b22ch3x14w8jaidmgnlm-source
source root is source
Running phase: patchPhase
applying patch /nix/store/a4ppc25nc2maiig17jm4n2d22pzh3l5j-0001-Fix-include-path-in-exported-CMake-targets.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 219 with fuzz 1 (offset 10 lines).
Hunk #2 succeeded at 251 (offset 9 lines).
Hunk #3 succeeded at 383 (offset 28 lines).
Hunk #4 succeeded at 405 (offset 32 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/share/doc/broker -DCMAKE_INSTALL_INFODIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0 -DCAF_ROOT=/nix/store/j7vw6h6gpmby0xqq3y7w7q342rbgswik-actor-framework-unstable-2024-01-07-zeek -DENABLE_STATIC_ONLY:BOOL=OFF -DPY_MOD_INSTALL_DIR=/nix/store/08dw50n7x8ag2qi18i70b35r62fsqvai-zeek-broker-6.2.0-py/lib/python3.13/site-packages/ -DPYBIND11_PYTHONLIBS_OVERWRITE=OFF -DPYTHON_EXECUTABLE=/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13 -DPYTHON_INCLUDE_DIR=/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/include/python3.13 -DPYTHON_SITE_PACKAGES=/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/site-packages
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test cxx17_already_works
-- Performing Test cxx17_already_works - Success
-- Performing Test BROKER_HAS_STD_FILESYSTEM
-- Performing Test BROKER_HAS_STD_FILESYSTEM - Success
-- Looking for include file emmintrin.h
-- Looking for include file emmintrin.h - found
-- Performing Test atomic64_builtin
-- Performing Test atomic64_builtin - Success
-- Found OpenSSL: /nix/store/wadq4gzybbvg5243d90l9x4mw3459r3a-openssl-3.5.1/lib/libcrypto.so (found version "3.5.1")
-- Using system CAF version 
-- Found Python: /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13 (found suitable version "3.13.5", minimum required is "3.5") found components: Interpreter Development Development.Module Development.Embed
-- Performing Test HAS_LTO_FLAG
-- Performing Test HAS_LTO_FLAG - Success
-- Python bindings will be built and installed to:
--   /nix/store/08dw50n7x8ag2qi18i70b35r62fsqvai-zeek-broker-6.2.0-py/lib/python3.13/site-packages/
CMake Warning (dev) at bindings/python/CMakeLists.txt:83 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.


==================|  Broker Config Summary  |====================
Version:         6.2.0
SO version:      4

Build Type:      Release
Install prefix:  /nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0
Library prefix:  /nix/store/6z29i29s0l7gflx0i63w9yj6ggxk7dwi-zeek-broker-6.2.0/lib
Shared libs:     yes
Static libs:     no

CC:              /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/gcc
CFLAGS:           -Wall -Wno-unused -funsigned-char -O3 -DNDEBUG
CXX:             /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++
CXXFLAGS:         -Wall -Wno-unused -funsigned-char -Wno-register -Werror=vla -funsigned-char  -Wall -Wno-unused -pedantic -ftemplate-depth=512 -ftemplate-backtrace-limit=0 -O3 -DNDEBUG

CAF:             0.18.5
Python bindings: yes
Zeek:            no
=================================================================

-- Configuring done (2.9s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    PYBIND11_PYTHONLIBS_OVERWRITE
    PYTHON_EXECUTABLE
    PYTHON_INCLUDE_DIR
    PYTHON_SITE_PACKAGES


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j4 SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash
[  1%] Building CXX object CMakeFiles/broker.dir/src/alm/multipath.cc.o
[  1%] Building CXX object CMakeFiles/broker.dir/src/address.cc.o
[  2%] Staging Python scripts in /build/source/build/python/broker
[  3%] Building C object CMakeFiles/broker.dir/3rdparty/sqlite3.c.o
[  3%] Built target python-scripts-stage
[  4%] Building CXX object CMakeFiles/broker.dir/src/alm/routing_table.cc.o
[  5%] Building CXX object CMakeFiles/broker.dir/src/builder.cc.o
[  5%] Building CXX object CMakeFiles/broker.dir/src/command_envelope.cc.o
[  6%] Building CXX object CMakeFiles/broker.dir/src/configuration.cc.o
[  7%] Building CXX object CMakeFiles/broker.dir/src/convert.cc.o
[  7%] Building CXX object CMakeFiles/broker.dir/src/data.cc.o
[  8%] Building CXX object CMakeFiles/broker.dir/src/data_envelope.cc.o
[  9%] Building CXX object CMakeFiles/broker.dir/src/detail/abstract_backend.cc.o
[  9%] Building CXX object CMakeFiles/broker.dir/src/detail/filesystem.cc.o
[ 10%] Building CXX object CMakeFiles/broker.dir/src/detail/flare.cc.o
[ 11%] Building CXX object CMakeFiles/broker.dir/src/detail/make_backend.cc.o
[ 11%] Building CXX object CMakeFiles/broker.dir/src/detail/memory_backend.cc.o
[ 12%] Building CXX object CMakeFiles/broker.dir/src/detail/monotonic_buffer_resource.cc.o
[ 13%] Building CXX object CMakeFiles/broker.dir/src/detail/opaque_type.cc.o
[ 13%] Building CXX object CMakeFiles/broker.dir/src/detail/peer_status_map.cc.o
[ 14%] Building CXX object CMakeFiles/broker.dir/src/detail/prefix_matcher.cc.o
[ 14%] Building CXX object CMakeFiles/broker.dir/src/detail/sink_driver.cc.o
[ 15%] Building CXX object CMakeFiles/broker.dir/src/detail/source_driver.cc.o
[ 16%] Building CXX object CMakeFiles/broker.dir/src/detail/sqlite_backend.cc.o
[ 16%] Building CXX object CMakeFiles/broker.dir/src/detail/store_state.cc.o
[ 17%] Building CXX object CMakeFiles/broker.dir/src/domain_options.cc.o
[ 18%] Building CXX object CMakeFiles/broker.dir/src/endpoint.cc.o
[ 18%] Building CXX object CMakeFiles/broker.dir/src/endpoint_id.cc.o
In function 'sqlite3Strlen30',
    inlined from 'sqlite3ColumnSetColl' at /build/source/3rdparty/sqlite3.c:114694:10:
/build/source/3rdparty/sqlite3.c:32670:28: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
32670 |   return 0x3fffffff & (int)strlen(z);
      |                            ^~~~~~~~~
In function 'sqlite3ColumnSetColl':
cc1: note: source object is likely at address zero
[ 19%] Building CXX object CMakeFiles/broker.dir/src/endpoint_info.cc.o
[ 20%] Building CXX object CMakeFiles/broker.dir/src/entity_id.cc.o
[ 20%] Building CXX object CMakeFiles/broker.dir/src/envelope.cc.o
[ 21%] Building CXX object CMakeFiles/broker.dir/src/error.cc.o
[ 22%] Building CXX object CMakeFiles/broker.dir/src/filter_type.cc.o
[ 22%] Building CXX object CMakeFiles/broker.dir/src/format/bin.cc.o
[ 23%] Building CXX object CMakeFiles/broker.dir/src/format/json.cc.o
[ 24%] Building CXX object CMakeFiles/broker.dir/src/internal/clone_actor.cc.o
[ 24%] Building CXX object CMakeFiles/broker.dir/src/internal/connector.cc.o
[ 25%] Building CXX object CMakeFiles/broker.dir/src/internal/connector_adapter.cc.o
[ 26%] Building CXX object CMakeFiles/broker.dir/src/internal/core_actor.cc.o
[ 26%] Building CXX object CMakeFiles/broker.dir/src/internal/flare_actor.cc.o
[ 27%] Building CXX object CMakeFiles/broker.dir/src/internal/json.cc.o
[ 28%] Building CXX object CMakeFiles/broker.dir/src/internal/json_client.cc.o
[ 28%] Building CXX object CMakeFiles/broker.dir/src/internal/json_type_mapper.cc.o
[ 29%] Building CXX object CMakeFiles/broker.dir/src/internal/master_actor.cc.o
[ 30%] Building CXX object CMakeFiles/broker.dir/src/internal/master_resolver.cc.o
[ 30%] Building CXX object CMakeFiles/broker.dir/src/internal/metric_collector.cc.o
[ 31%] Building CXX object CMakeFiles/broker.dir/src/internal/metric_exporter.cc.o
[ 31%] Building CXX object CMakeFiles/broker.dir/src/internal/metric_factory.cc.o
[ 32%] Building CXX object CMakeFiles/broker.dir/src/internal/metric_scraper.cc.o
[ 33%] Building CXX object CMakeFiles/broker.dir/src/internal/metric_view.cc.o
[ 33%] Building CXX object CMakeFiles/broker.dir/src/internal/peering.cc.o
[ 34%] Building CXX object CMakeFiles/broker.dir/src/internal/pending_connection.cc.o
[ 35%] Building CXX object CMakeFiles/broker.dir/src/internal/println.cc.o
[ 35%] Building CXX object CMakeFiles/broker.dir/src/internal/prometheus.cc.o
[ 36%] Building CXX object CMakeFiles/broker.dir/src/internal/store_actor.cc.o
[ 37%] Building CXX object CMakeFiles/broker.dir/src/internal/web_socket.cc.o
[ 37%] Building CXX object CMakeFiles/broker.dir/src/internal/wire_format.cc.o
[ 38%] Building CXX object CMakeFiles/broker.dir/src/internal_command.cc.o
[ 39%] Building CXX object CMakeFiles/broker.dir/src/mailbox.cc.o
[ 39%] Building CXX object CMakeFiles/broker.dir/src/network_info.cc.o
[ 40%] Building CXX object CMakeFiles/broker.dir/src/p2p_message_type.cc.o
[ 41%] Building CXX object CMakeFiles/broker.dir/src/peer_status.cc.o
[ 41%] Building CXX object CMakeFiles/broker.dir/src/ping_envelope.cc.o
[ 42%] Building CXX object CMakeFiles/broker.dir/src/pong_envelope.cc.o
[ 43%] Building CXX object CMakeFiles/broker.dir/src/port.cc.o
[ 43%] Building CXX object CMakeFiles/broker.dir/src/publisher.cc.o
[ 44%] Building CXX object CMakeFiles/broker.dir/src/routing_update_envelope.cc.o
[ 45%] Building CXX object CMakeFiles/broker.dir/src/shutdown_options.cc.o
[ 45%] Building CXX object CMakeFiles/broker.dir/src/status.cc.o
[ 46%] Building CXX object CMakeFiles/broker.dir/src/status_subscriber.cc.o
[ 47%] Building CXX object CMakeFiles/broker.dir/src/store.cc.o
[ 47%] Building CXX object CMakeFiles/broker.dir/src/store_event.cc.o
[ 48%] Building CXX object CMakeFiles/broker.dir/src/subnet.cc.o
[ 48%] Building CXX object CMakeFiles/broker.dir/src/subscriber.cc.o
[ 49%] Building CXX object CMakeFiles/broker.dir/src/telemetry/counter.cc.o
[ 50%] Building CXX object CMakeFiles/broker.dir/src/telemetry/gauge.cc.o
[ 50%] Building CXX object CMakeFiles/broker.dir/src/telemetry/histogram.cc.o
[ 51%] Building CXX object CMakeFiles/broker.dir/src/telemetry/metric_family.cc.o
[ 52%] Building CXX object CMakeFiles/broker.dir/src/telemetry/metric_registry.cc.o
[ 52%] Building CXX object CMakeFiles/broker.dir/src/telemetry/metric_registry_impl.cc.o
[ 53%] Building CXX object CMakeFiles/broker.dir/src/time.cc.o
[ 54%] Building CXX object CMakeFiles/broker.dir/src/topic.cc.o
[ 54%] Building CXX object CMakeFiles/broker.dir/src/variant.cc.o
[ 55%] Building CXX object CMakeFiles/broker.dir/src/variant_data.cc.o
[ 56%] Building CXX object CMakeFiles/broker.dir/src/variant_list.cc.o
[ 56%] Building CXX object CMakeFiles/broker.dir/src/variant_set.cc.o
[ 57%] Building CXX object CMakeFiles/broker.dir/src/variant_table.cc.o
[ 58%] Building CXX object CMakeFiles/broker.dir/src/variant_tag.cc.o
[ 58%] Building CXX object CMakeFiles/broker.dir/src/version.cc.o
[ 59%] Building CXX object CMakeFiles/broker.dir/src/worker.cc.o
[ 60%] Building CXX object CMakeFiles/broker.dir/src/zeek.cc.o
[ 60%] Linking CXX shared library lib/libbroker.so
[ 60%] Built target broker
[ 60%] Building CXX object bindings/python/CMakeFiles/_broker.dir/_broker.cpp.o
[ 60%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/alm/multipath.cc.o
[ 61%] Building CXX object CMakeFiles/broker-node.dir/src/broker-node.cc.o
[ 61%] Building CXX object CMakeFiles/broker-pipe.dir/src/broker-pipe.cc.o
[ 62%] Linking CXX executable bin/broker-pipe
[ 62%] Built target broker-pipe
[ 63%] Building CXX object bindings/python/CMakeFiles/_broker.dir/data.cpp.o
[ 64%] Linking CXX executable bin/broker-node
[ 65%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/alm/routing_table.cc.o
[ 65%] Built target broker-node
[ 65%] Building CXX object bindings/python/CMakeFiles/_broker.dir/enums.cpp.o
[ 66%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/backend.cc.o
[ 67%] Building CXX object tests/CMakeFiles/broker-benchmark.dir/benchmark/broker-benchmark.cc.o
[ 67%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/builder.cc.o
/build/source/tests/benchmark/broker-benchmark.cc: In function 'broker::list_builder {anonymous}::createEventArgs()':
/build/source/tests/benchmark/broker-benchmark.cc:138:12: error: 'sort' is not a member of 'std'; did you mean 'qsort'?
  138 |       std::sort(keys.begin(), keys.end());
      |            ^~~~
      |            qsort
/build/source/tests/benchmark/broker-benchmark.cc:144:14: error: 'sort' is not a member of 'std'; did you mean 'qsort'?
  144 |         std::sort(vals.begin(), vals.end());
      |              ^~~~
      |              qsort
[ 68%] Building CXX object bindings/python/CMakeFiles/_broker.dir/store.cpp.o
make[2]: *** [tests/CMakeFiles/broker-benchmark.dir/build.make:79: tests/CMakeFiles/broker-benchmark.dir/benchmark/broker-benchmark.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:452: tests/CMakeFiles/broker-benchmark.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 69%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/data.cc.o
[ 70%] Building CXX object bindings/python/CMakeFiles/_broker.dir/zeek.cpp.o
[ 71%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/detail/peer_status_map.cc.o
[ 71%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/format/bin.cc.o
[ 72%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/format/json.cc.o
[ 72%] Linking CXX shared module ../../python/broker/_broker.so
[ 73%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/domain_options.cc.o
[ 73%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/error.cc.o
[ 74%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/filter_type.cc.o
[ 75%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/channel.cc.o
[ 75%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/core_actor.cc.o
[ 76%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/json.cc.o
[ 77%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/metric_collector.cc.o
[ 77%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/metric_exporter.cc.o
[ 78%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/wire_format.cc.o
[ 78%] Built target _broker
[ 79%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/master.cc.o
[ 79%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/publisher.cc.o
[ 80%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/radix_tree.cc.o
[ 81%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/status.cc.o
[ 81%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/status_subscriber.cc.o
[ 82%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/store.cc.o
[ 83%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/store_event.cc.o
[ 83%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/subscriber.cc.o
[ 84%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/system/peering.cc.o
[ 84%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/system/shutdown.cc.o
[ 85%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/telemetry/histogram.cc.o
[ 86%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/test.cc.o
[ 86%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/topic.cc.o
[ 87%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/variant.cc.o
[ 88%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/zeek.cc.o
[ 88%] Linking CXX executable ../bin/broker-test
[ 88%] Built target broker-test
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/lhliw48dr2a9zwi4li04lvzzlq6iy8kw-zeek-broker-6.2.0.drv' failed with exit code 2;
       last 25 log lines:
       > [ 75%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/channel.cc.o
       > [ 75%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/core_actor.cc.o
       > [ 76%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/json.cc.o
       > [ 77%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/metric_collector.cc.o
       > [ 77%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/metric_exporter.cc.o
       > [ 78%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/internal/wire_format.cc.o
       > [ 78%] Built target _broker
       > [ 79%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/master.cc.o
       > [ 79%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/publisher.cc.o
       > [ 80%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/radix_tree.cc.o
       > [ 81%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/status.cc.o
       > [ 81%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/status_subscriber.cc.o
       > [ 82%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/store.cc.o
       > [ 83%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/store_event.cc.o
       > [ 83%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/subscriber.cc.o
       > [ 84%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/system/peering.cc.o
       > [ 84%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/system/shutdown.cc.o
       > [ 85%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/telemetry/histogram.cc.o
       > [ 86%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/test.cc.o
       > [ 86%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/topic.cc.o
       > [ 87%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/variant.cc.o
       > [ 88%] Building CXX object tests/CMakeFiles/broker-test.dir/cpp/zeek.cc.o
       > [ 88%] Linking CXX executable ../bin/broker-test
       > [ 88%] Built target broker-test
       > make: *** [Makefile:146: all] Error 2
       For full logs, run:
         nix log /nix/store/lhliw48dr2a9zwi4li04lvzzlq6iy8kw-zeek-broker-6.2.0.drv
error: 1 dependencies of derivation '/nix/store/y14mgfiybsmzdbjl1a6g216jpx8v0pc1-zeek-6.2.1.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@pSub @tobim 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425374
