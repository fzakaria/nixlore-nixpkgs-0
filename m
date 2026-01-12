From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Mon, 12 Jan 2026 17:06:04 +0000
Message-ID: <479136.c3739575577@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3739575577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479136 --package opencv --package opencv.tests`
Commit: `6cbf3b98c71c74fe7b638755b7858336882f82fd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencv.tests.opencv4-tests

  :white_check_mark: 12 packages built:

- opencv
- opencv.cxxdev (opencv.cxxdev.cxxdev, opencv.cxxdev.package_tests)
- opencv.package_tests (opencv.package_tests.cxxdev, opencv.package_tests.package_tests)
- opencv.tests.gst-plugins-bad
- opencv.tests.gst-plugins-bad.dev (opencv.tests.gst-plugins-bad.dev.dev)
- opencv.tests.pythonEnabled
- opencv.tests.pythonEnabled.cxxdev (opencv.tests.pythonEnabled.cxxdev.cxxdev, opencv.tests.pythonEnabled.cxxdev.package_tests)
- opencv.tests.pythonEnabled.package_tests (opencv.tests.pythonEnabled.package_tests.cxxdev, opencv.tests.pythonEnabled.package_tests.package_tests)
- opencv.tests.qimgv
- opencv.tests.withIpp
- opencv.tests.withIpp.cxxdev (opencv.tests.withIpp.cxxdev.cxxdev, opencv.tests.withIpp.cxxdev.package_tests)
- opencv.tests.withIpp.package_tests (opencv.tests.withIpp.package_tests.cxxdev, opencv.tests.withIpp.package_tests.package_tests)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencv.tests.opencv4-tests

  :white_check_mark: 9 packages built:

- opencv
- opencv.cxxdev (opencv.cxxdev.cxxdev, opencv.cxxdev.package_tests)
- opencv.package_tests (opencv.package_tests.cxxdev, opencv.package_tests.package_tests)
- opencv.tests.gst-plugins-bad
- opencv.tests.gst-plugins-bad.dev (opencv.tests.gst-plugins-bad.dev.dev)
- opencv.tests.pythonEnabled
- opencv.tests.pythonEnabled.cxxdev (opencv.tests.pythonEnabled.cxxdev.cxxdev, opencv.tests.pythonEnabled.cxxdev.package_tests)
- opencv.tests.pythonEnabled.package_tests (opencv.tests.pythonEnabled.package_tests.cxxdev, opencv.tests.pythonEnabled.package_tests.package_tests)
- opencv.tests.qimgv

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- opencv.tests.opencv4-tests

  :white_check_mark: 8 packages built:

- opencv
- opencv.cxxdev (opencv.cxxdev.cxxdev, opencv.cxxdev.package_tests)
- opencv.package_tests (opencv.package_tests.cxxdev, opencv.package_tests.package_tests)
- opencv.tests.gst-plugins-bad
- opencv.tests.gst-plugins-bad.dev (opencv.tests.gst-plugins-bad.dev.dev)
- opencv.tests.pythonEnabled
- opencv.tests.pythonEnabled.cxxdev (opencv.tests.pythonEnabled.cxxdev.cxxdev, opencv.tests.pythonEnabled.cxxdev.package_tests)
- opencv.tests.pythonEnabled.package_tests (opencv.tests.pythonEnabled.package_tests.cxxdev, opencv.tests.pythonEnabled.package_tests.package_tests)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- opencv.tests.opencv4-tests

  :white_check_mark: 8 packages built:

- opencv
- opencv.cxxdev (opencv.cxxdev.cxxdev, opencv.cxxdev.package_tests)
- opencv.package_tests (opencv.package_tests.cxxdev, opencv.package_tests.package_tests)
- opencv.tests.gst-plugins-bad
- opencv.tests.gst-plugins-bad.dev (opencv.tests.gst-plugins-bad.dev.dev)
- opencv.tests.pythonEnabled
- opencv.tests.pythonEnabled.cxxdev (opencv.tests.pythonEnabled.cxxdev.cxxdev, opencv.tests.pythonEnabled.cxxdev.package_tests)
- opencv.tests.pythonEnabled.package_tests (opencv.tests.pythonEnabled.package_tests.cxxdev, opencv.tests.pythonEnabled.package_tests.package_tests)

---

Error logs: `x86_64-linux`

opencv.tests.opencv4-tests
<pre>[----------] Global test environment tear-down
[ SKIPSTAT ] 88 tests skipped
[ SKIPSTAT ] TAG=&#x27;mem_6gb&#x27; skip 2 tests
[ SKIPSTAT ] TAG=&#x27;verylong&#x27; skip 1 tests
[ SKIPSTAT ] TAG=&#x27;skip_bigdata&#x27; skip 1 tests
[ SKIPSTAT ] TAG=&#x27;skip_other&#x27; skip 84 tests
[==========] 12360 tests from 294 test cases ran. (310225 ms total)
[  PASSED  ] 12354 tests.
[  FAILED  ] 6 tests, listed below:
[  FAILED  ] hal_intrin128.int32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.int64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float64x2_CPP_EMULATOR

 6 FAILED TESTS
  YOU HAVE 14 DISABLED TESTS

</pre>

---

Error logs: `aarch64-linux`

opencv.tests.opencv4-tests
<pre>[----------] Global test environment tear-down
[ SKIPSTAT ] 90 tests skipped
[ SKIPSTAT ] TAG=&#x27;mem_6gb&#x27; skip 2 tests
[ SKIPSTAT ] TAG=&#x27;verylong&#x27; skip 1 tests
[ SKIPSTAT ] TAG=&#x27;skip_bigdata&#x27; skip 1 tests
[ SKIPSTAT ] TAG=&#x27;skip_other&#x27; skip 86 tests
[==========] 12260 tests from 294 test cases ran. (235039 ms total)
[  PASSED  ] 12254 tests.
[  FAILED  ] 6 tests, listed below:
[  FAILED  ] hal_intrin128.int32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.int64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float64x2_CPP_EMULATOR

 6 FAILED TESTS
  YOU HAVE 14 DISABLED TESTS

</pre>

---

Error logs: `x86_64-darwin`

opencv.tests.opencv4-tests
<pre>copying path &#x27;/nix/store/1wljgxzl0gnl621a4i1c0rdjcph9yv9f-libshout-2.4.6&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0nq52vz61xk0krk8hkdhvlrs23ljmj0r-popt-1.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2j3dr3dbd9596k97rzkbimdgs6x1waqq-taglib-2.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/asxbszd3d47q0b0aqbssq7qa6m0q4xvz-tremor-unstable-2018-03-16&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fwhckphpgr1ynwizvfi1y16lgzn2bvbk-wavpack-5.8.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ryks3m8v7q0ljrdwhinlxp7dgnsw2fna-gstreamer-1.26.5-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/n1c8gpj2ryw9bni9hdday65abl5sppnp-gst-plugins-base-1.26.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2lc5i1zljm9fymai0xihk7kxh0q18crj-libdv-1.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/w7qvyb22iw80is6v3f1krbyn105vqkyw-gst-plugins-base-1.26.5-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/x3x2kgvi6dg9z9k3063xxppw0pliwhgk-gst-plugins-good-1.26.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5f3zgwz0sg8zdhkqjh79ryz0nbck084f-gst-plugins-good-1.26.5-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
structuredAttrs is enabled
genericBuild: Preparing test data
genericBuild: Using GTEST_FILTER: -AsyncAPICancelation/cancel*:Photo_CalibrateDebevec.regression
genericBuild: Running accuracy tests
genericBuild: Running accuracy test: core
dyld[96859]: Library not loaded: @rpath/libopencv_highgui.413.dylib
  Referenced from: &lt;5F83FA49-965B-3814-8698-E308617A9FAE&gt; /nix/store/cvh93qjr3n9jy3ad7fx991r9awjnj9c9-opencv-4.13.0-package_tests/opencv_test_core
  Reason: no LC_RPATH&#x27;s found
/nix/store/p12gg17qapvis57vjxsqa07jbz911852-stdenv-darwin/setup: line 1826: 96859 Abort trap: 6              ${testRunner}/nix/store/cvh93qjr3n9jy3ad7fx991r9awjnj9c9-opencv-4.13.0-package_tests/opencv_test_${testName} --test_threads=$NIX_BUILD_CORES</pre>

---

Error logs: `aarch64-darwin`

opencv.tests.opencv4-tests
<pre>copying path &#x27;/nix/store/g6nga1nyjnp47pc74il5vwcpsz9g893r-libshout-2.4.6&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/g77jcfng1n653jpd93190i2aqvgkxzx7-taglib-2.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3px6ac26i1dmcsb9s379nr6hv6c4q9s4-wavpack-5.8.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/39pr92a1gq679s0p2vxmy20251mqssld-gst-plugins-good-1.26.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/drg0nigjgz3rl627rymd0m2rkinyhi6p-gst-plugins-good-1.26.5-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
structuredAttrs is enabled
genericBuild: Preparing test data
genericBuild: Using GTEST_FILTER: -AsyncAPICancelation/cancel*:Photo_CalibrateDebevec.regression
genericBuild: Running accuracy tests
genericBuild: Running accuracy test: core
dyld[59543]: Library not loaded: @rpath/libopencv_highgui.413.dylib
  Referenced from: &lt;9DC048DD-34D7-3216-A829-A995C4ADB0F7&gt; /nix/store/qslfbhgmas82m4lqqb5pjp2w8hj5s9km-opencv-4.13.0-package_tests/opencv_test_core
  Reason: no LC_RPATH&#x27;s found
/nix/store/clv1pd90ggci9f92dqss3kyixfw70lh6-stdenv-darwin/setup: line 1826: 59543 Abort trap: 6              ${testRunner}/nix/store/qslfbhgmas82m4lqqb5pjp2w8hj5s9km-opencv-4.13.0-package_tests/opencv_test_${testName} --test_threads=$NIX_BUILD_CORES</pre>
