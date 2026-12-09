From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: fix darwin-sandbox detection inside a sandbox
Date: Wed, 09 Dec 2026 02:26:28 +0000
Message-ID: <599663.c7538160278@nixpkgs.nixlore.dev>
In-Reply-To: <599663@nixpkgs.nixlore.dev>
References: <599663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599663#issuecomment-7538160278
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599663`
Commit: `4ef4dc3b5e52f1b61bbe6b9c12a4f820b46ad2e1`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- bant

  ✅ 2 packages built:

- bazel_9
- verible

---

bant
<pre>		return execute(repository_ctx, [script_path] + dirs)
	File &quot;/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 206, column 32, in execute
		auto_configure_fail(
	File &quot;/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/lib_cc_configure.bzl&quot;, line 112, column 9, in auto_configure_fail
		fail(&quot;\n%sAuto-Configuration Error:%s %s\n&quot; % (red, no_color, msg))
Error in fail:
Auto-Configuration Error: non-zero exit code: 1, command [&quot;/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include&quot;, &quot;/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include&quot;, &quot;/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/6g1ijxm39v6lp7jh9zjb36dx09fs6fir-libSystem-B/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: no such package &#x27;@@rules_cc++cc_configure_extension+local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [&quot;/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include&quot;, &quot;/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include&quot;, &quot;/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/6g1ijxm39v6lp7jh9zjb36dx09fs6fir-libSystem-B/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: /nix/var/nix/builds/nix-70696-1626474011/source/bant/frontend/BUILD:82:11: //bant/frontend:node-printer depends on @@rules_cc++cc_configure_extension+local_config_cc//:cc-compiler-darwin_arm64 in repository @@rules_cc++cc_configure_extension+local_config_cc which failed to fetch. no such package &#x27;@@rules_cc++cc_configure_extension+local_config_cc//&#x27;:
Auto-Configuration Error: non-zero exit code: 1, command [&quot;/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include&quot;, &quot;/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include&quot;, &quot;/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include&quot;, &quot;/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include&quot;, &quot;/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include&quot;, &quot;/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks&quot;, &quot;/nix/store/6g1ijxm39v6lp7jh9zjb36dx09fs6fir-libSystem-B/include&quot;, &quot;/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/resource-root/share&quot;, &quot;/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1&quot;, &quot;/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk&quot;], stderr: (src/main/tools/process-wrapper-legacy.cc:80: &quot;execvp(/nix/var/nix/builds/nix-70696-1626474011/output/external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh, ...)&quot;: Operation not permitted
)
ERROR: Analysis of target &#x27;//bant/frontend:node-printer&#x27; failed; build aborted: Analysis failed
INFO: Elapsed time: 3.157s, Critical Path: 0.31s
INFO: 3 processes: 1 internal, 2 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
ERROR: No test targets were found, yet testing was requested
</pre>

Built with `--option sandbox true`.
