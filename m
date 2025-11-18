From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Tue, 18 Nov 2025 09:11:30 +0000
Message-ID: <426611.c3546363263@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3546363263
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed on darwin-aarch64 
```

building '/nix/store/m8ksawwc4vanpzsy2r5kqgdrxxb6zwk5-arrow-cpp-22.0.0.drv'...
error: builder for '/nix/store/m8ksawwc4vanpzsy2r5kqgdrxxb6zwk5-arrow-cpp-22.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Providing CMake module for Findre2Alt as part of Arrow CMake package
       > -- Found BZip2: /nix/store/yjrp55qn1ykjschb40sks6dvjxd0nv5q-bzip2-1.0.8/lib/libbz2.dylib (found version "1.0.8")
       > -- Looking for BZ2_bzCompressInit
       > -- Looking for BZ2_bzCompressInit - found
       > -- Providing CMake module for Findutf8proc as part of Arrow CMake package
       > -- Found abslAlt: 1 (found version "20250814")
       > -- Providing CMake module for FindabslAlt as part of ArrowFlight CMake package
       > -- Providing CMake module for FindgRPCAlt as part of ArrowFlight CMake package
       > -- Found nlohmann_json: /nix/store/kcaq4m1yl3fi5hcbgbhk5xav4kqycpqa-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version "3.12.0")
       > -- Found nlohmann_json headers: /nix/store/kcaq4m1yl3fi5hcbgbhk5xav4kqycpqa-nlohmann_json-3.12.0/include;/nix/store/kcaq4m1yl3fi5hcbgbhk5xav4kqycpqa-nlohmann_json-3.12.0/include
       > -- Found hdfs.h at: /nix/var/nix/builds/nix-build-arrow-cpp-22.0.0.drv-0/b/source/cpp/thirdparty/hadoop/include/hdfs.h
       > -- Providing CMake module for FindorcAlt as part of Arrow CMake package
       > -- Found ORC static library: /nix/store/8sh411gicsfcidiqin7d302hcpsiadrn-apache-orc-2.1.2/lib/liborc.a
       > -- Found ORC headers: /nix/store/8sh411gicsfcidiqin7d302hcpsiadrn-apache-orc-2.1.2/include
       > CMake Error at /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
       >   Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindCURL.cmake:284 (find_package_handle_standard_args)
       >   cmake_modules/ThirdpartyToolchain.cmake:1372 (find_package)
       >   cmake_modules/ThirdpartyToolchain.cmake:5273 (find_curl)
       >   CMakeLists.txt:523 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/m8ksawwc4vanpzsy2r5kqgdrxxb6zwk5-arrow-cpp-22.0.0.drv'.

```
