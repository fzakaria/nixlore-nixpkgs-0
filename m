From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] verible: fix build on aarch64-darwin
Date: Mon, 19 Oct 2026 21:04:17 +0000
Message-ID: <575419.c6277283984@nixpkgs.nixlore.dev>
In-Reply-To: <575419@nixpkgs.nixlore.dev>
References: <575419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575419#issuecomment-6277283984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575419`
Commit: `de41595957522cd57adaed13cc5fae19fcc09435`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- verible

---

verible
<pre>		return execute(repository_ctx, [script_path] + dirs)
	File &quot;/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 206, column 32, in execute
		auto_configure_fail(
	File &quot;/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 112, column 9, in auto_configure_fail
		fail(&quot;\n%sAuto-Configuration Error:%s %s\n&quot; % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/jwzc3wlgxc7sqlaa849icbm9k5lf2lmg-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/nqwlm6v9jcfbyff8rfaz3dprj0cnjjap-flex-2.6.4/include&quot;, &quot;/nix/store/fj9hrvy7y5pd3vjmmg56qa7sxsrkrixn-python3-3.13.15/include&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/6nx5n0gdfa1cgilbz5csv13n16h280fh-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/lapafgfi4zjqc1d0zsh7340hah3v6z3q-libiconv-113-dev/include&quot;, &quot;/nix/store/54ivpd5wn2bccmr0f1rgiyw5kslj1dcf-libresolv-93-dev/include&quot;, &quot;/nix/store/a0a0s4w7yha6b4svm8wmazrz84i6c7hx-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/417jjis8il32i7hlfgsmv320rjhi99qg-libSystem-B/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/jwzc3wlgxc7sqlaa849icbm9k5lf2lmg-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/nqwlm6v9jcfbyff8rfaz3dprj0cnjjap-flex-2.6.4/include&quot;, &quot;/nix/store/fj9hrvy7y5pd3vjmmg56qa7sxsrkrixn-python3-3.13.15/include&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/6nx5n0gdfa1cgilbz5csv13n16h280fh-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/lapafgfi4zjqc1d0zsh7340hah3v6z3q-libiconv-113-dev/include&quot;, &quot;/nix/store/54ivpd5wn2bccmr0f1rgiyw5kslj1dcf-libresolv-93-dev/include&quot;, &quot;/nix/store/a0a0s4w7yha6b4svm8wmazrz84i6c7hx-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/417jjis8il32i7hlfgsmv320rjhi99qg-libSystem-B/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: /nix/var/nix/builds/nix-83097-324013256/source/verible/common/util/BUILD:450:8: //verible/common/util:iterator-adaptors_test depends on @@rules_cc~~cc_configure_extension~local_config_cc//:cc-compiler-darwin_arm64 in repository @@rules_cc~~cc_configure_extension~local_config_cc which failed to fetch. no such package &#x27;@@rules_cc~~cc_configure_extension~local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, &quot;/nix/store/jwzc3wlgxc7sqlaa849icbm9k5lf2lmg-zulu-ca-jdk-21.0.11/include&quot;, &quot;/nix/store/nqwlm6v9jcfbyff8rfaz3dprj0cnjjap-flex-2.6.4/include&quot;, &quot;/nix/store/fj9hrvy7y5pd3vjmmg56qa7sxsrkrixn-python3-3.13.15/include&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include&quot;, &quot;/nix/store/6nx5n0gdfa1cgilbz5csv13n16h280fh-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/lapafgfi4zjqc1d0zsh7340hah3v6z3q-libiconv-113-dev/include&quot;, &quot;/nix/store/54ivpd5wn2bccmr0f1rgiyw5kslj1dcf-libresolv-93-dev/include&quot;, &quot;/nix/store/a0a0s4w7yha6b4svm8wmazrz84i6c7hx-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/0dvqwbs8vxwq0nkjgq9bxnky5prhn7vv-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/417jjis8il32i7hlfgsmv320rjhi99qg-libSystem-B/include&quot;, &quot;/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/9xp7s5p6cjznhcr14qsp96xcc3s1yhsa-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-83097-324013256/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: Analysis of target &#x27;//verible/common/util:iterator-adaptors_test&#x27; failed; build aborted: Analysis failed
INFO: Elapsed time: 5.095s, Critical Path: 2.21s
INFO: 15 processes: 1 internal, 14 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
ERROR: No test targets were found, yet testing was requested
</pre>
