From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verible: fix darwin hash
Date: Sun, 07 Sep 2025 22:26:08 +0000
Message-ID: <441058.c3264111600@nixpkgs.nixlore.dev>
In-Reply-To: <441058@nixpkgs.nixlore.dev>
References: <441058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441058#issuecomment-3264111600
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `bazel-7-6-0` dependency derivation fails to build with:
```
ERROR: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//': BUILD file not found in directory '' of external repository @@bazel_tools~xcode_configure_extension~local_config_xcode. Add a BUILD file to a directory to mark it as a package.
ERROR: /private/tmp/nix-build-bazel-7.6.0.drv-0/bazel_TrE9NQum/out/external/bazel_tools/tools/cpp/BUILD:125:6: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//': BUILD file not found in directory '' of external repository @@bazel_tools~xcode_configure_extension~local_config_xcode. Add a BUILD file to a directory to mark it as a package. and referenced by '@@bazel_tools//tools/cpp:host_xcodes'
ERROR: Analysis of target '//src:bazel_nojdk' failed; build aborted: Analysis failed
INFO: Elapsed time: 14.127s, Critical Path: 0.02s
INFO: 1 process: 1 internal.
ERROR: Build did NOT complete successfully
FAILED:

ERROR: Could not build Bazel
```
