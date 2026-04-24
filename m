From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Fri, 24 Apr 2026 20:38:11 +0000
Message-ID: <510423.c4316211749@nixpkgs.nixlore.dev>
In-Reply-To: <510423@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#issuecomment-4316211749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Analyzing: 9 targets (284 packages loaded, 20844 targets configured)
ERROR: /nix/var/nix/builds/nix-7819-319230957/output/external/bazel_tools/tools/cpp/BUILD:58:19: in cc_toolchain_alias rule @@bazel_tools//tools/cpp:current_cc_toolchain:
Traceback (most recent call last):
        File "/virtual_builtins_bzl/common/cc/cc_toolchain_alias.bzl", line 26, column 48, in _impl
        File "/virtual_builtins_bzl/common/cc/cc_helper.bzl", line 225, column 17, in _find_cpp_toolchain
Error in fail: Unable to find a CC toolchain using toolchain resolution. Target: @@bazel_tools//tools/cpp:current_cc_toolchain, Platform: @@apple_support~//platforms:macos_x86_64, Exec platform: @@bazel_tools//tools:host_platform
ERROR: /nix/var/nix/builds/nix-7819-319230957/output/external/bazel_tools/tools/cpp/BUILD:58:19: Analysis of target '@@bazel_tools//tools/cpp:current_cc_toolchain' failed
ERROR: Analysis of target '//src/tools:codesearch' failed; build aborted: Analysis failed
INFO: Elapsed time: 62.488s
INFO: 0 processes.
ERROR: Build did NOT complete successfully
```
