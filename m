From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Wed, 15 Apr 2026 19:10:04 +0000
Message-ID: <500215.c4254739304@nixpkgs.nixlore.dev>
In-Reply-To: <500215@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#issuecomment-4254739304
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500215`
Commit: [`2459b610d111d2ed01aa87b76f535a8db1d1ef14`](https://github.com/NixOS/nixpkgs/commit/2459b610d111d2ed01aa87b76f535a8db1d1ef14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2459b610d111d2ed01aa87b76f535a8db1d1ef14..pull/500215/head))
Merge: [`a7217c8ec282512bbfae6744734b7dfaaa88cf45`](https://github.com/NixOS/nixpkgs/commit/a7217c8ec282512bbfae6744734b7dfaaa88cf45)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/24469619056

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500215-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/4i8i5x8i2gkb53jqy4rc3lyjh42pr8mc-depthai-core-3.5.0 \
  /nix/store/xagmyl6jwy6ib21c9nrr2jp6hrwmddbg-depthai-data-3.5.0 \
  /nix/store/knkiwqbh6xnngz0pvl3g34rglyhijapn-xlink-0-unstable-2026-02-03 \
  /nix/store/gz3mlwadibs7r0h7aqd0hx7ryvwhm0wr-xlink-0-unstable-2026-02-03-share
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500215-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/c1qvjjgbrl5fjgfcq5grnjkbcxl90psa-depthai-core-3.5.0 \
  /nix/store/5hrcky789h2mdqjdn6aaiza8xayxibzx-depthai-data-3.5.0 \
  /nix/store/imslfhpfwr6libpa915pjj917sib5vqw-xlink-0-unstable-2026-02-03 \
  /nix/store/1vbkfw37nmadldhhhb9q2lbk2d5vzhpa-xlink-0-unstable-2026-02-03-share
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500215-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/zzscmggrznkv5lnmsr7hqb9hs697rq9p-depthai-data-3.5.0 \
  /nix/store/94j7kh1dl9655pxwihrbfvj3zvw64iwh-xlink-0-unstable-2026-02-03 \
  /nix/store/1h2fkg7b0xpqzhyabiivl5lfmpfgqav9-xlink-0-unstable-2026-02-03-share
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500215-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/s37dh4qfkg7g00ybzksq99gngdv4ynfl-depthai-data-3.5.0 \
  /nix/store/67azca9hsnvlj9nsqkvin5c1n6g1n2bi-xlink-0-unstable-2026-02-03 \
  /nix/store/1d3j7pjh4vprgga2dvn0dyqkhfzk8yfa-xlink-0-unstable-2026-02-03-share
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- depthai-core

  :white_check_mark: 3 packages built:

- depthai-data
- xlink
- xlink.share

---

Error logs: `x86_64-darwin`

depthai-core
<pre>      dai::node::AutoCalibration::AutoCalibration() in Pipeline.cpp.o
      dai::DeviceNodeCRTP&lt;dai::DeviceNode, dai::node::AutoCalibration, dai::AutoCalibrationProperties&gt;::DeviceNodeCRTP() in Pipeline.cpp.o
      dai::node::AutoCalibration::AutoCalibration(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
      dai::DeviceNodeCRTP&lt;dai::DeviceNode, dai::node::AutoCalibration, dai::AutoCalibrationProperties&gt;::DeviceNodeCRTP(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::DynamicCalibrationProperties&quot;, referenced from:
      dai::node::DynamicCalibration::DynamicCalibration() in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::node::AutoCalibration&quot;, referenced from:
      dai::node::AutoCalibration::AutoCalibration() in Pipeline.cpp.o
      dai::node::AutoCalibration::AutoCalibration(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::node::DynamicCalibration&quot;, referenced from:
      dai::node::DynamicCalibration::DynamicCalibration() in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/depthai-core.dir/build.make:2689: libdepthai-core.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:226: CMakeFiles/depthai-core.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- depthai-core

  :white_check_mark: 3 packages built:

- depthai-data
- xlink
- xlink.share

---

Error logs: `aarch64-darwin`

depthai-core
<pre>      dai::node::AutoCalibration::AutoCalibration() in Pipeline.cpp.o
      dai::DeviceNodeCRTP&lt;dai::DeviceNode, dai::node::AutoCalibration, dai::AutoCalibrationProperties&gt;::DeviceNodeCRTP() in Pipeline.cpp.o
      dai::node::AutoCalibration::AutoCalibration(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
      dai::DeviceNodeCRTP&lt;dai::DeviceNode, dai::node::AutoCalibration, dai::AutoCalibrationProperties&gt;::DeviceNodeCRTP(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::DynamicCalibrationProperties&quot;, referenced from:
      dai::node::DynamicCalibration::DynamicCalibration() in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::node::AutoCalibration&quot;, referenced from:
      dai::node::AutoCalibration::AutoCalibration() in Pipeline.cpp.o
      dai::node::AutoCalibration::AutoCalibration(std::__1::shared_ptr&lt;dai::Device&gt; const&amp;) in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for dai::node::DynamicCalibration&quot;, referenced from:
      dai::node::DynamicCalibration::DynamicCalibration() in Pipeline.cpp.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/depthai-core.dir/build.make:2689: libdepthai-core.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:226: CMakeFiles/depthai-core.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
