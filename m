From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: cleanup
Date: Tue, 18 Nov 2025 09:24:27 +0000
Message-ID: <461572.c3546418559@nixpkgs.nixlore.dev>
In-Reply-To: <461572@nixpkgs.nixlore.dev>
References: <461572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461572#issuecomment-3546418559
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed on darwin-aarch64
```
error: builder for '/nix/store/hixdkcp6jjk3xm0j24lf9b8yq5rv9xfg-arrow-cpp-22.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Looking for BZ2_bzCompressInit - found
       > -- Using pkg-config package for bzip2 that is used by arrow for static link
       > -- Providing CMake module for Findutf8proc as part of Arrow CMake package
       > -- Using pkg-config package for libutf8proc that is used by arrow for static link
       > -- Found abslAlt: 1 (found version "20250814")
       > -- Providing CMake module for FindabslAlt as part of ArrowFlight CMake package
       > -- Providing CMake module for FindgRPCAlt as part of ArrowFlight CMake package
       > -- Using pkg-config package for grpc++ that is used by arrow-flight for static link
       > -- Found nlohmann_json: /nix/store/kz0g1k6xl65081d65ab7miqgpv58g2vh-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version "3.12.0")
       > -- Found nlohmann_json headers: /nix/store/kz0g1k6xl65081d65ab7miqgpv58g2vh-nlohmann_json-3.12.0/include;/nix/store/kz0g1k6xl65081d65ab7miqgpv58g2vh-nlohmann_json-3.12.0/include
       > -- Found hdfs.h at: /nix/var/nix/builds/nix-build-arrow-cpp-22.0.0.drv-0/b/source/cpp/thirdparty/hadoop/include/hdfs.h
       > -- Providing CMake module for FindorcAlt as part of Arrow CMake package
       > -- Found ORC static library: /nix/store/qv44k1bp218kc2c7x2rxy5d4pzmb403f-apache-orc-2.1.2/lib/liborc.a
       > -- Found ORC headers: /nix/store/qv44k1bp218kc2c7x2rxy5d4pzmb403f-apache-orc-2.1.2/include
       > CMake Error at /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
       >   Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
       >   cmake_modules/ThirdpartyToolchain.cmake:1372 (find_package)
       >   cmake_modules/ThirdpartyToolchain.cmake:5273 (find_curl)
       >   CMakeLists.txt:523 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/hixdkcp6jjk3xm0j24lf9b8yq5rv9xfg-arrow-cpp-22.0.0.drv'.

```
