From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_clickhouse:_25.7.4.11_=E2=86=92_25.7.5.34?=
Date: Wed, 27 Aug 2025 18:41:52 +0000
Message-ID: <437161.c3229341989@nixpkgs.nixlore.dev>
In-Reply-To: <437161@nixpkgs.nixlore.dev>
References: <437161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437161#issuecomment-3229341989
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437161`
Commit: [`b71494e8ec8067f736f1fb7cf11c12d40c98c894`](https://github.com/NixOS/nixpkgs/commit/b71494e8ec8067f736f1fb7cf11c12d40c98c894) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b71494e8ec8067f736f1fb7cf11c12d40c98c894..pull/437161/head))
Merge: [`719ebf88abd3f0ab0e2e381c7c621f41873defec`](https://github.com/NixOS/nixpkgs/commit/719ebf88abd3f0ab0e2e381c7c621f41873defec)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17267680264

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clickhouse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clickhouse

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clickhouse

---

Error logs: `x86_64-darwin`

clickhouse
<pre>-- Performing Test SUPPORTS_CFLAG_no_nrvo
-- Performing Test SUPPORTS_CFLAG_no_nrvo - Failed
-- Flag -Wno-nrvo is unsupported
-- Flag -Wno-nrvo is unsupported
-- compiler C   = /nix/store/sk64pqcbz38adiwcpdl7lizn59pv5000-clang-wrapper-19.1.7/bin/clang  -fdiagnostics-color=always  -mssse3 -msse4.1 -msse4.2 -mpclmul -mpopcnt -ffile-prefix-map=/nix/build/nix-build-clickhouse-25.7.5.34-stable.drv-7091-1078076604/source=. -falign-functions=32 -mbranches-within-32B-boundaries -ffp-contract=off  -fdiagnostics-absolute-paths -fPIC -Wframe-larger-than=65536 -Weverything -Wpedantic -Wvla-cxx-extension -Wno-return-type-c-linkage -Wno-zero-length-array -Wno-c++98-compat-pedantic -Wno-c++98-compat -Wno-c++20-compat -Wno-sign-conversion -Wno-implicit-int-conversion -Wno-implicit-int-float-conversion -Wno-ctad-maybe-unsupported -Wno-disabled-macro-expansion -Wno-documentation-unknown-command -Wno-double-promotion -Wno-exit-time-destructors -Wno-float-equal -Wno-global-constructors -Wno-missing-prototypes -Wno-missing-variable-declarations -Wno-padded -Wno-switch-enum -Wno-undefined-func-template -Wno-unused-template -Wno-weak-template-vtables -Wno-weak-vtables -Wno-thread-safety-negative -Wno-unsafe-buffer-usage -Wno-switch-default -O3 -DNDEBUG
-- compiler CXX = /nix/store/sk64pqcbz38adiwcpdl7lizn59pv5000-clang-wrapper-19.1.7/bin/clang++  -fdiagnostics-color=always -fsized-deallocation  -mssse3 -msse4.1 -msse4.2 -mpclmul -mpopcnt -ffile-prefix-map=/nix/build/nix-build-clickhouse-25.7.5.34-stable.drv-7091-1078076604/source=. -falign-functions=32 -mbranches-within-32B-boundaries -ffp-contract=off  -fdiagnostics-absolute-paths -fstrict-vtable-pointers -fPIC -Wall -Wextra -Wframe-larger-than=65536 -Weverything -Wpedantic -Wvla-cxx-extension -Wno-return-type-c-linkage -Wno-zero-length-array -Wno-c++98-compat-pedantic -Wno-c++98-compat -Wno-c++20-compat -Wno-sign-conversion -Wno-implicit-int-conversion -Wno-implicit-int-float-conversion -Wno-ctad-maybe-unsupported -Wno-disabled-macro-expansion -Wno-documentation-unknown-command -Wno-double-promotion -Wno-exit-time-destructors -Wno-float-equal -Wno-global-constructors -Wno-missing-prototypes -Wno-missing-variable-declarations -Wno-padded -Wno-switch-enum -Wno-undefined-func-template -Wno-unused-template -Wno-weak-template-vtables -Wno-weak-vtables -Wno-thread-safety-negative -Wno-unsafe-buffer-usage -Wno-switch-default -O3 -DNDEBUG
-- LINKER_FLAGS =  -Wl,-no_warn_duplicate_libraries -fuse-ld=lld -Wl,-U,_inside_main
-- Will build ClickHouse 25.7.5.1 revision 54504
-- StorageFileLog is only supported on Linux
-- ClickHouse extra components:
-- Self-extracting executable: OFF
-- ClickHouse keeper-converter mode: ON
-- ClickHouse Keeper: ON
-- ClickHouse keeper-client mode: ON
-- bash_completion will be written to /nix/store/x1xxdi2bavskkqahspwbl92f196sgnz1-clickhouse-25.7.5.34-stable/share/bash-completion/completions
-- Adding dummy chdig targets (for nfpm)
-- Adding alias chc
-- Adding alias chl
-- Adding alias ch
-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clickhouse

---

Error logs: `aarch64-darwin`

clickhouse
<pre>-- Performing Test SUPPORTS_CFLAG_no_nrvo
-- Performing Test SUPPORTS_CFLAG_no_nrvo - Failed
-- Flag -Wno-nrvo is unsupported
-- Flag -Wno-nrvo is unsupported
-- compiler C   = /nix/store/h7ffc87hpc62k16b4fgv1h1z1h7m6xi2-clang-wrapper-19.1.7/bin/clang  -fdiagnostics-color=always  -march=armv8.2-a+simd+crypto+dotprod+ssbs+rcpc+bf16 -ffile-prefix-map=/nix/build/nix-build-clickhouse-25.7.5.34-stable.drv-3914-2165811760/source=. -falign-functions=32 -ffp-contract=off  -fdiagnostics-absolute-paths -fPIC -Wframe-larger-than=65536 -Weverything -Wpedantic -Wvla-cxx-extension -Wno-return-type-c-linkage -Wno-zero-length-array -Wno-c++98-compat-pedantic -Wno-c++98-compat -Wno-c++20-compat -Wno-sign-conversion -Wno-implicit-int-conversion -Wno-implicit-int-float-conversion -Wno-ctad-maybe-unsupported -Wno-disabled-macro-expansion -Wno-documentation-unknown-command -Wno-double-promotion -Wno-exit-time-destructors -Wno-float-equal -Wno-global-constructors -Wno-missing-prototypes -Wno-missing-variable-declarations -Wno-padded -Wno-switch-enum -Wno-undefined-func-template -Wno-unused-template -Wno-weak-template-vtables -Wno-weak-vtables -Wno-thread-safety-negative -Wno-unsafe-buffer-usage -Wno-switch-default -O3 -DNDEBUG
-- compiler CXX = /nix/store/h7ffc87hpc62k16b4fgv1h1z1h7m6xi2-clang-wrapper-19.1.7/bin/clang++  -fdiagnostics-color=always -fsized-deallocation  -march=armv8.2-a+simd+crypto+dotprod+ssbs+rcpc+bf16 -ffile-prefix-map=/nix/build/nix-build-clickhouse-25.7.5.34-stable.drv-3914-2165811760/source=. -falign-functions=32 -ffp-contract=off  -fdiagnostics-absolute-paths -fstrict-vtable-pointers -fPIC -Wall -Wextra -Wframe-larger-than=65536 -Weverything -Wpedantic -Wvla-cxx-extension -Wno-return-type-c-linkage -Wno-zero-length-array -Wno-c++98-compat-pedantic -Wno-c++98-compat -Wno-c++20-compat -Wno-sign-conversion -Wno-implicit-int-conversion -Wno-implicit-int-float-conversion -Wno-ctad-maybe-unsupported -Wno-disabled-macro-expansion -Wno-documentation-unknown-command -Wno-double-promotion -Wno-exit-time-destructors -Wno-float-equal -Wno-global-constructors -Wno-missing-prototypes -Wno-missing-variable-declarations -Wno-padded -Wno-switch-enum -Wno-undefined-func-template -Wno-unused-template -Wno-weak-template-vtables -Wno-weak-vtables -Wno-thread-safety-negative -Wno-unsafe-buffer-usage -Wno-switch-default -O3 -DNDEBUG
-- LINKER_FLAGS =  -Wl,-no_warn_duplicate_libraries -fuse-ld=lld -Wl,-U,_inside_main
-- Will build ClickHouse 25.7.5.1 revision 54504
-- StorageFileLog is only supported on Linux
-- ClickHouse extra components:
-- Self-extracting executable: OFF
-- ClickHouse keeper-converter mode: ON
-- ClickHouse Keeper: ON
-- ClickHouse keeper-client mode: ON
-- bash_completion will be written to /nix/store/sk692k9vv9b6253cizdff2m1bzjyyngp-clickhouse-25.7.5.34-stable/share/bash-completion/completions
-- Adding dummy chdig targets (for nfpm)
-- Adding alias chc
-- Adding alias chl
-- Adding alias ch
-- Configuring incomplete, errors occurred!</pre>
