From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 15:53:07 +0000
Message-ID: <477789.c3779081814@nixpkgs.nixlore.dev>
In-Reply-To: <477789@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#issuecomment-3779081814
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on darwin with:
```
CMake Error at /nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/share/cmake-4.1/Modules/GoogleTestAddTests.cmake:132 (message):
  Error running test executable.

    Path: '/nix/var/nix/builds/nix-88795-4214266846/source/build/src/mpl/test/cpp/TestSnapper'
    Working directory: '/nix/var/nix/builds/nix-88795-4214266846/source/src/mpl/test/cpp'
    Result: Process terminated due to timeout
    Output:
      Running main() from /nix/var/nix/builds/nix-36021-734476712/source/googletest/src/gtest_main.cc
      TestSnapper.
        ManufacturingGrid
        SingleLayer
        DoubleLayer
        MultiPitchPattern
        MultiOriginPattern
        SingleLayerWithUnalignablePin
        SingleLayerWithUnalignablePinThrowsException


Call Stack (most recent call first):
  /nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/share/cmake-4.1/Modules/GoogleTestAddTests.cmake:275 (gtest_discover_tests_impl)


make[2]: *** [src/mpl/test/cpp/CMakeFiles/TestSnapper.dir/build.make:338: src/mpl/test/cpp/TestSnapper] Error 1
make[2]: *** Suppression du fichier « src/mpl/test/cpp/TestSnapper »
make[1]: *** [CMakeFiles/Makefile2:11001: src/mpl/test/cpp/CMakeFiles/TestSnapper.dir/all] Error 2
```
