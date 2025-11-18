From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.chromaprint
Date: Tue, 18 Nov 2025 06:32:08 +0000
Message-ID: <462793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462793
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build the package

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[54/54] Linking CXX executable tests/all_tests
FAILED: [code=1] tests/all_tests tests/all_tests[1]_tests.cmake /build/source/build/tests/all_tests[1]_tests.cmake
: && /nix/store/ll6nwzzhwnz8ad1zgkq562wrixi26yy4-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -Wall -O3 -DNDEBUG  src/CMakeFiles/chromaprint_objs.dir/avresample/resample2.c.o src/CMakeFiles/chromaprint_objs.dir/fft_lib_avtx.cpp.o src/CMakeFiles/chromaprint_objs.dir/audio_processor.cpp.o src/CMakeFiles/chromaprint_objs.dir/chroma.cpp.o src/CMakeFiles/chromaprint_objs.dir/chroma_resampler.cpp.o src/CMakeFiles/chromaprint_objs.dir/chroma_filter.cpp.o src/CMakeFiles/chromaprint_objs.dir/spectrum.cpp.o src/CMakeFiles/chromaprint_objs.dir/fft.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprinter.cpp.o src/CMakeFiles/chromaprint_objs.dir/image_builder.cpp.o src/CMakeFiles/chromaprint_objs.dir/simhash.cpp.o src/CMakeFiles/chromaprint_objs.dir/silence_remover.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprint_calculator.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprint_compressor.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprint_decompressor.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprinter_configuration.cpp.o src/CMakeFiles/chromaprint_objs.dir/fingerprint_matcher.cpp.o src/CMakeFiles/chromaprint_objs.dir/utils/base64.cpp.o tests/CMakeFiles/all_tests.dir/main.cpp.o tests/CMakeFiles/all_tests.dir/test_api.cpp.o tests/CMakeFiles/all_tests.dir/test_utils.cpp.o tests/CMakeFiles/all_tests.dir/test_quantizer.cpp.o tests/CMakeFiles/all_tests.dir/test_filter.cpp.o tests/CMakeFiles/all_tests.dir/test_filter_utils.cpp.o tests/CMakeFiles/all_tests.dir/test_audio_processor.cpp.o tests/CMakeFiles/all_tests.dir/test_simhash.cpp.o tests/CMakeFiles/all_tests.dir/test_chromaprint.cpp.o tests/CMakeFiles/all_tests.dir/test_chroma.cpp.o tests/CMakeFiles/all_tests.dir/test_chroma_filter.cpp.o tests/CMakeFiles/all_tests.dir/test_chroma_resampler.cpp.o tests/CMakeFiles/all_tests.dir/test_fingerprint_compressor.cpp.o tests/CMakeFiles/all_tests.dir/test_fingerprint_decompressor.cpp.o tests/CMakeFiles/all_tests.dir/test_fingerprint_matcher.cpp.o tests/CMakeFiles/all_tests.dir/test_silence_remover.cpp.o tests/CMakeFiles/all_tests.dir/test_moving_average.cpp.o tests/CMakeFiles/all_tests.dir/test_utils_gradient.cpp.o tests/CMakeFiles/all_tests.dir/test_utils_gaussian_filter.cpp.o tests/CMakeFiles/all_tests.dir/__/src/fft_test.cpp.o tests/CMakeFiles/all_tests.dir/__/src/audio/audio_slicer_test.cpp.o tests/CMakeFiles/all_tests.dir/__/src/utils/base64_test.cpp.o tests/CMakeFiles/all_tests.dir/__/src/utils/rolling_integral_image_test.cpp.o tests/CMakeFiles/all_tests.dir/__/src/audio/ffmpeg_audio_reader_test.cpp.o -o tests/all_tests  -Wl,-rpath,/build/source/build/lib:/build/source/build/src  -lm  lib/libgtest_main.so.1.16.0  lib/libgtest.so.1.16.0  src/libchromaprint.so.1.6.0  -lm  /nix/store/n979dk0v9hb9ja7aqcilqvjglxmr5j94-ffmpeg-headless-riscv64-unknown-linux-gnu-7.1.1-lib/lib/libavformat.so  /nix/store/n979dk0v9hb9ja7aqcilqvjglxmr5j94-ffmpeg-headless-riscv64-unknown-linux-gnu-7.1.1-lib/lib/libavcodec.so  /nix/store/n979dk0v9hb9ja7aqcilqvjglxmr5j94-ffmpeg-headless-riscv64-unknown-linux-gnu-7.1.1-lib/lib/libavutil.so  /nix/store/n979dk0v9hb9ja7aqcilqvjglxmr5j94-ffmpeg-headless-riscv64-unknown-linux-gnu-7.1.1-lib/lib/libswresample.so && cd /build/source/build/tests && /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake -D TEST_TARGET=all_tests -D TEST_EXECUTABLE=/build/source/build/tests/all_tests -D TEST_EXECUTOR= -D TEST_WORKING_DIR=/build/source -D TEST_EXTRA_ARGS= -D "TEST_PROPERTIES=VS_DEBUGGER_WORKING_DIRECTORY;/build/source" -D TEST_PREFIX= -D TEST_SUFFIX= -D TEST_FILTER= -D NO_PRETTY_TYPES=FALSE -D NO_PRETTY_VALUES=FALSE -D TEST_LIST=all_tests_TESTS -D CTEST_FILE=/build/source/build/tests/all_tests[1]_tests.cmake -D TEST_DISCOVERY_TIMEOUT=100 -D TEST_DISCOVERY_EXTRA_ARGS= -D TEST_XML_OUTPUT_DIR= -P /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/share/cmake-4.1/Modules/GoogleTestAddTests.cmake
/build/source/build/tests/all_tests: line 1: ELF�L@: not found
/build/source/build/tests/all_tests: line 7: syntax error: unterminated quoted string
CMake Error at /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/share/cmake-4.1/Modules/GoogleTestAddTests.cmake:132 (message):
  Error running test executable.

    Path: '/build/source/build/tests/all_tests'
    Working directory: '/build/source'
    Result: 2
    Output:
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.11 (Xantusia), 25.11.20251002.6033412`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/hbmffmfg8gnp2ahfw29w1y4avzqsliyn-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/462793
