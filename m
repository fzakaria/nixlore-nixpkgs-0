From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Sat, 18 Jul 2026 19:35:34 +0000
Message-ID: <541557.c5012635006@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-5012635006
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this one is a real failure

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541557 --checkout commit`
Commit: `7ddbc35e37b7eb03d7b6436ad43fd760768c1e5b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- verible

---

verible
<pre>                return execute(repository_ctx, [script_path] + dirs)
        File &quot;/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 206, column 32, in execute
                auto_configure_fail(
        File &quot;/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 112, column 9, in auto_configure_fail
                fail(&quot;\n%sAuto-Configuration Error:%s %s\n&quot; % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/8031y49b5bpbi1m4jwyp3rh4ag4zbzmy-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/8s26q0nfd8965z2cr3y5wxcvzq1b3dsp-flex-2.6.4/include&quot;, &quot;/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/include&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/fdj018w4kwpf6z44xx50kqq45s4d4qd4-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/x9zqgwph8i92jppic911kwpwld30drwn-libiconv-113-dev/include&quot;, &quot;/nix/store/d9c396x8j8vbryva8faci0mspr0gy9dy-libresolv-93-dev/include&quot;, &quot;/nix/store/793ahpr1s2jjh53kcw9p0lr0lvg86nid-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/pkffhs9nv92mbwgiihl6s22lkjb05ir8-libSystem-B/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/8031y49b5bpbi1m4jwyp3rh4ag4zbzmy-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/8s26q0nfd8965z2cr3y5wxcvzq1b3dsp-flex-2.6.4/include&quot;, &quot;/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/include&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/fdj018w4kwpf6z44xx50kqq45s4d4qd4-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/x9zqgwph8i92jppic911kwpwld30drwn-libiconv-113-dev/include&quot;, &quot;/nix/store/d9c396x8j8vbryva8faci0mspr0gy9dy-libresolv-93-dev/include&quot;, &quot;/nix/store/793ahpr1s2jjh53kcw9p0lr0lvg86nid-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/pkffhs9nv92mbwgiihl6s22lkjb05ir8-libSystem-B/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: /nix/var/nix/builds/nix-23587-1906741326/source/verible/common/analysis/BUILD:202:11: //verible/common/analysis:line-linter-test-utils depends on @@rules_cc~~cc_configure_extension~local_config_cc//:cc-compiler-darwin_arm64 in repository @@rules_cc~~cc_configure_extension~local_config_cc which failed to fetch. no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/8031y49b5bpbi1m4jwyp3rh4ag4zbzmy-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/8s26q0nfd8965z2cr3y5wxcvzq1b3dsp-flex-2.6.4/include&quot;, &quot;/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/include&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/fdj018w4kwpf6z44xx50kqq45s4d4qd4-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/x9zqgwph8i92jppic911kwpwld30drwn-libiconv-113-dev/include&quot;, &quot;/nix/store/d9c396x8j8vbryva8faci0mspr0gy9dy-libresolv-93-dev/include&quot;, &quot;/nix/store/793ahpr1s2jjh53kcw9p0lr0lvg86nid-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/ag12vlxrx98yq5cnb50wbv3ypbbfcha5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/pkffhs9nv92mbwgiihl6s22lkjb05ir8-libSystem-B/include&quot;, &quot;/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/gsqmr8nh01cj85ry705r5a4x81s1aid0-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-23587-1906741326/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: Analysis of target &#x27;//verible/common/analysis:line-linter-test-utils&#x27; failed; build aborted: Analysis failed
INFO: Elapsed time: 2.413s, Critical Path: 1.01s
INFO: 15 processes: 1 internal, 14 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
ERROR: No test targets were found, yet testing was requested
</pre>

full log here: https://gist.github.com/pbsds/3eed76d6db586694d562ba0c7d62b6b6
