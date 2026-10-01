From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_26 aarch64-linux
Date: Thu, 01 Oct 2026 10:24:18 +0000
Message-ID: <568974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568974
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs#nodejs_26`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347365005

### Relevant log output
```console
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.bignum.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.bignum.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/bignum.cc -o obj/deps/v8/src/base/numbers/v8_libbase.bignum.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/bignum.h:8,
                 from ../../deps/v8/src/base/numbers/bignum.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[20/1875] CXX obj/deps/v8/src/base/numbers/v8_libbase.dtoa.o
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.dtoa.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.dtoa.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/dtoa.cc -o obj/deps/v8/src/base/numbers/v8_libbase.dtoa.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/dtoa.h:8,
                 from ../../deps/v8/src/base/numbers/dtoa.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[21/1875] CXX obj/deps/v8/src/base/platform/v8_libbase.condition-variable.o
[22/1875] CXX obj/deps/v8/src/base/numbers/v8_libbase.strtod.o
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.strtod.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.strtod.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/strtod.cc -o obj/deps/v8/src/base/numbers/v8_libbase.strtod.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/strtod.h:8,
                 from ../../deps/v8/src/base/numbers/strtod.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[23/1875] CXX obj/deps/v8/src/base/v8_libbase.emulated-virtual-address-subspace.o
[24/1875] CXX obj/deps/v8/src/base/v8_libbase.vlq-base64.o
[25/1875] CXX obj/deps/v8/src/base/v8_libbase.region-allocator.o
[26/1875] CXX obj/deps/v8/src/base/numbers/v8_libbase.fixed-dtoa.o
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.fixed-dtoa.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.fixed-dtoa.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/fixed-dtoa.cc -o obj/deps/v8/src/base/numbers/v8_libbase.fixed-dtoa.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/fixed-dtoa.h:8,
                 from ../../deps/v8/src/base/numbers/fixed-dtoa.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[27/1875] CXX obj/deps/v8/src/base/v8_libbase.sys-info.o
[28/1875] CXX obj/deps/v8/src/base/sanitizer/v8_libbase.lsan-page-allocator.o
[29/1875] CXX obj/deps/v8/src/base/sanitizer/v8_libbase.lsan-virtual-address-space.o
[30/1875] CXX obj/deps/v8/src/base/platform/v8_libbase.time.o
[31/1875] CXX obj/deps/v8/src/base/numbers/v8_libbase.bignum-dtoa.o
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.bignum-dtoa.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.bignum-dtoa.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/bignum-dtoa.cc -o obj/deps/v8/src/base/numbers/v8_libbase.bignum-dtoa.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/bignum-dtoa.h:8,
                 from ../../deps/v8/src/base/numbers/bignum-dtoa.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[32/1875] CXX obj/deps/v8/src/base/numbers/v8_libbase.fast-dtoa.o
FAILED: [code=1] obj/deps/v8/src/base/numbers/v8_libbase.fast-dtoa.o 
g++ -MMD -MF obj/deps/v8/src/base/numbers/v8_libbase.fast-dtoa.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/numbers/fast-dtoa.cc -o obj/deps/v8/src/base/numbers/v8_libbase.fast-dtoa.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/numbers/fast-dtoa.h:8,
                 from ../../deps/v8/src/base/numbers/fast-dtoa.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
[33/1875] CXX obj/deps/v8/src/base/v8_libbase.strings.o
FAILED: [code=1] obj/deps/v8/src/base/v8_libbase.strings.o 
g++ -MMD -MF obj/deps/v8/src/base/v8_libbase.strings.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D__STDC_FORMAT_MACROS -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_LINUX '-DV8_EMBEDDER_STRING="-node.34"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DV8_ENABLE_PRIVATE_MAPPING_FORK_OPTIMIZATION -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DBUILDING_V8_BASE_SHARED -DV8_LOGGING_LEVEL=1 -I../../deps/v8 -I../../deps/v8/include -I/nix/store/xs601a79fywk3qwsz74gl66p7hv2p2sm-zlib-1.3.2-dev/include -I/nix/store/la7shckvcd5ngy44vd535ryl6mfq6pvv-llhttp-9.4.3-dev/include -I/nix/store/4n3mlp0w4dnb273fqd9j052y3ykfwv45-libuv-1.52.1-dev/include -I/nix/store/sbw5f5r1jk2hkasnz47vmwjb9xwc5j9a-abseil-cpp-20260817.0-dev/include -I/nix/store/pjpkdh7hx8jgcwam3hjrvxj3j9d917i8-ada-4.0.0-dev/include -I/nix/store/yggz9vgdf4bqn0c5d04z8lmi0kly0idb-simdjson-4.6.8-dev/include -I/nix/store/c2vksrczv7mrvs3nh34ppb9779gqxpqj-simdutf-9.1.1-dev/include -I/nix/store/rlfnslpl503gsd57gma8k0w4ym468dx6-brotli-1.2.0-dev/include -I/nix/store/3vykrwvqlgzvsk87fyqmi778z9xn50m4-c-ares-1.34.8-dev/include -I/nix/store/6nvynb78xv4sb7jmmxi9s1iilhfd0yyv-gtest-1.18.0-dev/include -I/nix/store/1rvyy70b333w7jxda6jpf3fjzayqyamc-hdrhistogram_c-0.11.10/include -I/nix/store/kaw30zb13q0lzvwkx5hgxd10zhvfqjdz-libhwy-1.4.0-dev/include -I/nix/store/7hia40x8vvngw70pj9swzcgjsyarzn6g-merve-1.2.2-dev/include -I/nix/store/daqa0rl5l80vxgmi03l2x6wpdf4r2ql1-nbytes-0.1.4-dev/include -I/nix/store/bvf03id3xxgkpkw2ay29j5k6hcqivgk7-nghttp2-1.70.0-dev/include -I/nix/store/08xbcm1nz0p9wjyl7c8lcsa4nli2wg26-nghttp3-1.17.0-dev/include -I/nix/store/m28xvsp0sdvckkw63w9xyxn815v2d76m-ngtcp2-1.23.0-dev/include -I/nix/store/pr5bvzdbxwsckcklb4nl8km15l90z8vc-lief-0.17.6/include -I/nix/store/74r7ps7mmjw10fl23xsgcp7ss09jrkjr-sqlite-3.53.3-dev/include -I/nix/store/5x73y49ccdjj689i7sr4siygjnb4ngp5-libffi-3.8.0-dev/include -I/nix/store/s13d872wpka96xghs6b7yx37dskv77m3-temporal_capi-0.2.6-dev/include -I/nix/store/nad36ah3djlwpb3c6snrznsi7ij5gw2m-uvwasi-0.0.23-dev/include -I/nix/store/scbwh60gnm0k1hi6cmj61arzzi3qi3lh-zstd-1.5.7-dev/include -I/nix/store/bj6g7wwnxl0cyy0815myddqd5pgfmpf1-openssl-3.5.8-dev/include -I/nix/store/dl0wapybzl0vijnliafw4h6j6xanxwkw-icu4c-78.3-dev/include -fvisibility=hidden -fvisibility-inlines-hidden -pthread -Wno-unused-parameter -Wno-strict-overflow -Wno-return-type -Wno-int-in-bool-context -Wno-deprecated -Wno-stringop-overflow -Wno-stringop-overread -Wno-restrict -Wno-array-bounds -Wno-nonnull -Wno-dangling-pointer -flax-vector-conversions -O3 -fno-omit-frame-pointer -fdata-sections -ffunction-sections -O3 -fno-rtti -fno-exceptions -fno-strict-aliasing -std=gnu++20 -Wno-invalid-offsetof  -c ../../deps/v8/src/base/strings.cc -o obj/deps/v8/src/base/v8_libbase.strings.o
In file included from ../../deps/v8/src/base/algorithm.h:12,
                 from ../../deps/v8/src/base/vector.h:15,
                 from ../../deps/v8/src/base/strings.h:10,
                 from ../../deps/v8/src/base/strings.cc:5:
../../deps/v8/src/base/memcopy.h: In function 'void v8::base::SimdMemCopy(void*, const void*, size_t)':
../../deps/v8/src/base/memcopy.h:57:23: error: 'CHAR_BIT' was not declared in this scope
   57 |       sizeof(count) * CHAR_BIT - bits::CountLeadingZeros(count - 1);
      |                       ^~~~~~~~
../../deps/v8/src/base/memcopy.h:21:1: note: 'CHAR_BIT' is defined in header '<climits>'; this is probably fixable by adding '#include <climits>'
   20 | #include <arm_neon.h>
  +++ |+#include <climits>
   21 | #endif
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.2.5, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568974
