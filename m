From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Fri, 24 Apr 2026 07:49:40 +0000
Message-ID: <510423.c4311535727@nixpkgs.nixlore.dev>
In-Reply-To: <510423@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#issuecomment-4311535727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Analyzing: 9 targets (95 packages loaded, 2253 targets configured)
INFO: Repository bazel_tools~cc_configure_extension~local_config_cc instantiated at:
  <builtin>: in <toplevel>
Repository rule cc_autoconf defined at:
  /nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/cc_configure.bzl:109:30: in <toplevel>
ERROR: /nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/lib_cc_configure.bzl:112:9: An error occurred during the fetch of repository 'bazel_tools~cc_configure_extension~local_config_cc':
   Traceback (most recent call last):
        File "/nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/cc_configure.bzl", line 91, column 33, in cc_autoconf_impl
                configure_unix_toolchain(repository_ctx, cpu_value, overriden_tools)
        File "/nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 389, column 46, in configure_unix_toolchain
                overriden_tools["ar"] = _find_generic(repository_ctx, "libtool", "LIBTOOL", overriden_tools)
        File "/nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/unix_cc_configure.bzl", line 311, column 32, in _find_generic
                auto_configure_fail(msg)
        File "/nix/var/nix/builds/nix-83274-1763117567/output/external/bazel_tools/tools/cpp/lib_cc_configure.bzl", line 112, column 9, in auto_configure_fail
                fail("\n%sAuto-Configuration Error:%s %s\n" % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
ERROR: no such package '@@bazel_tools~cc_configure_extension~local_config_cc//':
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
ERROR: /nix/var/nix/builds/nix-83274-1763117567/source/src/tools/BUILD:41:10: //src/tools:codesearchtool depends on @@bazel_tools~cc_configure_extension~local_config_cc//:cc-compiler-darwin_arm64 in repository @@bazel_tools~cc_configure_extension~local_config_cc which failed to fetch. no such package '@@bazel_tools~cc_configure_extension~local_config_cc//':
Auto-Configuration Error: Cannot find libtool or LIBTOOL; either correct your path or set the LIBTOOL environment variable
ERROR: Analysis of target '//src/tools:analyze-re' failed; build aborted: Analysis failed
INFO: Elapsed time: 14.812s
INFO: 0 processes.
ERROR: Build did NOT complete successfully
```
