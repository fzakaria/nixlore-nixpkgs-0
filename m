From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Thu, 23 Jul 2026 08:38:01 +0000
Message-ID: <541557.c5056214483@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-5056214483
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i managed to turn of the sandbox for this run

(I only have access to a remote darwin machine)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541557`
Commit: `7ddbc35e37b7eb03d7b6436ad43fd760768c1e5b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- verible

---

verible
<pre>                auto_configure_fail(
        File &quot;/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 112, column 9, in auto_configure_fail
                fail(&quot;\n%sAuto-Configuration Error:%s %s\n&quot; % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/ljhp4g36iax57hiqf5abr5d9g2bhzj9c-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/762jkmv90q46y4kyjjlmz173mmq195pn-flex-2.6.4/include&quot;, &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/include&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include&quot;, &quot;/nix/store/vzlm74nmm2jr9h14bi991whyxl2wi6cc-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/qlz8vlabr2fhwvrqf9jy4rshdif99k71-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/rpahl7plvxnhf7657752rzc5yi2hfm3h-libresolv-96-dev/include&quot;, &quot;/nix/store/ird7fmc22q0vjxcj8klxymdvg34qyvy6-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/bj3f7sg3rr5r4lzxbip2v91a7jfrsg1w-libSystem-B/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/ljhp4g36iax57hiqf5abr5d9g2bhzj9c-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/762jkmv90q46y4kyjjlmz173mmq195pn-flex-2.6.4/include&quot;, &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/include&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include&quot;, &quot;/nix/store/vzlm74nmm2jr9h14bi991whyxl2wi6cc-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/qlz8vlabr2fhwvrqf9jy4rshdif99k71-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/rpahl7plvxnhf7657752rzc5yi2hfm3h-libresolv-96-dev/include&quot;, &quot;/nix/store/ird7fmc22q0vjxcj8klxymdvg34qyvy6-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/bj3f7sg3rr5r4lzxbip2v91a7jfrsg1w-libSystem-B/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: /nix/var/nix/builds/nix-88538-3188594659/output/external/bazel_tools/tools/cpp/BUILD:183:14: @@bazel_tools//tools/cpp:compiler depends on @@rules_cc~~cc_configure_extension~local_config_cc//:cc-compiler-darwin_arm64 in repository @@rules_cc~~cc_configure_extension~local_config_cc which failed to fetch. no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/ljhp4g36iax57hiqf5abr5d9g2bhzj9c-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/762jkmv90q46y4kyjjlmz173mmq195pn-flex-2.6.4/include&quot;, &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/include&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include&quot;, &quot;/nix/store/vzlm74nmm2jr9h14bi991whyxl2wi6cc-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/qlz8vlabr2fhwvrqf9jy4rshdif99k71-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/rpahl7plvxnhf7657752rzc5yi2hfm3h-libresolv-96-dev/include&quot;, &quot;/nix/store/ird7fmc22q0vjxcj8klxymdvg34qyvy6-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/6a0pzgxqn2k3xp1vg5nbm8gkjmxr1znp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/bj3f7sg3rr5r4lzxbip2v91a7jfrsg1w-libSystem-B/include&quot;, &quot;/nix/store/wzp8w4j2vadz23gxic4xhb8mw3g46rv6-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/ibcp24il4gz4jrdq1sykhcgn9znzfv9f-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-88538-3188594659/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: /nix/var/nix/builds/nix-88538-3188594659/output/external/protobuf~/build_defs/BUILD.bazel:59:29: errors encountered resolving select() keys for @@protobuf~//build_defs:config_msvc
ERROR: /nix/var/nix/builds/nix-88538-3188594659/output/external/protobuf~/BUILD.bazel:348:10: errors encountered resolving select() keys for @@protobuf~//:protoc
ERROR: Analysis of target &#x27;//third_party/proto/kythe:storage_proto&#x27; failed; build aborted: Analysis failed
INFO: Elapsed time: 2.386s, Critical Path: 0.94s
INFO: 15 processes: 1 internal, 14 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
ERROR: No test targets were found, yet testing was requested
</pre>

---

full log: https://gist.github.com/pbsds/4c62a1379443dfe85f9228abf4b8acf9
