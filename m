From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] D 2.112.1
Date: Thu, 14 May 2026 01:38:37 +0000
Message-ID: <479273.c4446638058@nixpkgs.nixlore.dev>
In-Reply-To: <479273@nixpkgs.nixlore.dev>
References: <479273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479273#issuecomment-4446638058
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479273`
Commit: [`358879062d8cd08d71679947880106d509d39690`](https://github.com/NixOS/nixpkgs/commit/358879062d8cd08d71679947880106d509d39690) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/358879062d8cd08d71679947880106d509d39690..pull/479273/head))
Merge: [`e3f28c641817bda3f4dae5da1ad040efa05b52de`](https://github.com/NixOS/nixpkgs/commit/e3f28c641817bda3f4dae5da1ad040efa05b52de)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25835715423

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- btdu
- ddhx
- dformat
- dmd
- dplusplus
- dscanner
- dstep
- dtools
- dub
- dubBuildHook
- dubCheckHook
- inochi-creator
- inochi-session
- literate
- luneta
- serve-d

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- btdu
- ddhx
- dformat
- dplusplus
- dscanner
- dstep
- dtools
- dub
- dubBuildHook
- dubCheckHook
- inochi-creator
- inochi-session
- literate
- luneta
- serve-d

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dplusplus
- dtools
- serve-d

  :white_check_mark: 9 packages built:

- ddhx
- dformat
- dscanner
- dstep
- dub
- dubBuildHook
- dubCheckHook
- literate
- luneta

---

Error logs: `aarch64-darwin`

dtools
<pre>Warning: supplying the --target arm64-apple-macos14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: directory not found for option &#x27;-L/nix/store/8ha9pg291cvsv9vwh8rra68n5xr8yd6y-llvm-18.1.8-lib/lib/clang/18/lib/darwin&#x27;
generated/osx/64/rdmd_test generated/osx/64/rdmd -m64 \
   --rdmd-default-compiler=/nix/store/46s5xxyn01cxrbvycpywqw1qpdvndgsc-ldc-1.41.0/bin/ldmd2 \
   --test-compilers=/nix/store/46s5xxyn01cxrbvycpywqw1qpdvndgsc-ldc-1.41.0/bin/ldmd2 \

object.Exception@rdmd_test.d(692): stat /private/tmp/ldmd2
mkdirRecurse /private/tmp/.rdmd-351
write /private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d
dirEntries /private/tmp/.rdmd-351
stat /private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d
mkdirRecurse /private/tmp/.rdmd-351
mkdirRecurse /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6
lock /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/rdmd.lock
mkdirRecurse /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/objs
spawn [&quot;/private/tmp/ldmd2&quot;, &quot;-m64&quot;, &quot;-d&quot;, &quot;-v&quot;, &quot;-o-&quot;, &quot;/private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d&quot;, &quot;-I/private/tmp/.rdmd-351&quot;]
remove /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/rdmd.deps
std.process.ProcessException@std/process.d(1302): Failed to execute &#x27;/private/tmp/ldmd2&#x27; (Permission denied)
----------------
----------------make: *** [Makefile:127: test_rdmd] Broken pipe: 13</pre>
