From: "MicroTransactionsMatterToo" <MicroTransactionsMatterToo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ltspice
Date: Tue, 24 Nov 2026 00:37:01 +0000
Message-ID: <592355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592355
X-GitHub-Login: MicroTransactionsMatterToo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Attempt to install ltspice, it fails

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Hydra search was broken at the time of filing the issue

### Relevant log output

```console
Truncated due to character limits

  181 | static GParamSpec* wixl_wix_component_group_ref_properties[WIXL_WIX_COMPONENT_GROUP_REF_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/wixl/wixl.p/wix.c:176:20: warning: 'wixl_wix_component_ref_properties' defined but not used [-Wunused-variable]
  176 | static GParamSpec* wixl_wix_component_ref_properties[WIXL_WIX_COMPONENT_REF_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/wixl/wixl.p/wix.c:55:20: warning: 'wixl_wix_fragment_properties' defined but not used [-Wunused-variable]
   55 | static GParamSpec* wixl_wix_fragment_properties[WIXL_WIX_FRAGMENT_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/wixl/wixl.p/wix.c:36:20: warning: 'wixl_wix_text_properties' defined but not used [-Wunused-variable]
   36 | static GParamSpec* wixl_wix_text_properties[WIXL_WIX_TEXT_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~
tools/wixl/wixl.p/wix.c:31:20: warning: 'wixl_wix_node_properties' defined but not used [-Wunused-variable]
   31 | static GParamSpec* wixl_wix_node_properties[WIXL_WIX_NODE_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~
tools/wixl/wixl.p/wix.c:26:20: warning: 'wixl_wix_node_visitor_properties' defined but not used [-Wunused-variable]
   26 | static GParamSpec* wixl_wix_node_visitor_properties[WIXL_WIX_NODE_VISITOR_NUM_PROPERTIES];
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[93/93] Linking target tools/wixl/wixl
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ninja: no work to do.
mesonCheckPhase flags: --timeout-multiplier=0
[1/1] 🌑 msitools:Tools tests                   0s
[K▶ 1/1 testdatabase shouldn't print fail [1;31mFAIL          [0m
[1/1] 🌒 msitools:Tools tests                   0s   0/1 subtests passed
[K▶ 1/1 msibuild - empty MSI      [1;31mFAIL          [0m
[1/1] 🌓 msitools:Tools tests                   0s   3/5 subtests passed
[K▶ 1/1 msibuild - UUID           [1;31mFAIL          [0m
[1/1] 🌔 msitools:Tools tests                   0s   3/6 subtests passed
[K▶ 1/1 msibuild - UUID does not change [1;31mFAIL          [0m
[1/1] 🌕 msitools:Tools tests                   0s   3/7 subtests passed
[K▶ 1/1 msibuild - Set summary    [1;31mFAIL          [0m
[1/1] 🌖 msitools:Tools tests                   0s   3/8 subtests passed
[K▶ 1/1 msibuild - add stream     [1;31mFAIL          [0m
[1/1] 🌗 msitools:Tools tests                   0s   3/9 subtests passed
[K▶ 1/1 msibuild - add tables     [1;31mFAIL          [0m
[1/1] 🌘 msitools:Tools tests                   0s   3/10 subtests passed
[K[1/1] 🌑 msitools:Tools tests                   1s   3/10 subtests passed
[K▶ 1/1 msibuild - add tables and definitions [1;31mFAIL          [0m
[1/1] 🌒 msitools:Tools tests                   1s   3/11 subtests passed
[K▶ 1/1 msibuild - seperate invocations [1;31mFAIL          [0m
[1/1] 🌓 msitools:Tools tests                   1s   3/12 subtests passed
[K▶ 1/1 msibuild - add table with data [1;31mFAIL          [0m
[1/1] 🌔 msitools:Tools tests                   1s   3/13 subtests passed
[K▶ 1/1 msibuild - add table with stream [1;31mFAIL          [0m
[1/1] 🌕 msitools:Tools tests                   1s   3/14 subtests passed
[K▶ 1/1 msibuild - update _SummaryInformation table [1;31mFAIL          [0m
[1/1] 🌖 msitools:Tools tests                   1s   3/15 subtests passed
[K[1/1] 🌗 msitools:Tools tests                   2s   14/26 subtests passed
[K1/1 msitools:Tools tests        [1;31mERROR         [0m  2.10s   exit status 1
[1;31m>>> [0mSRCDIR=/build/msitools-0.106 MESON_TEST_ITERATION=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/msitools-0.106/build/libmsi MALLOC_PERTURB_=152 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 BUILDDIR=/build/msitools-0.106/build UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/msitools-0.106/subprojects/bats-core/bin/bats --tap /build/msitools-0.106/tests
 ✀  
[1;36mstderr:[0m

(test program exited with status code 1)



Summary of Failures:

1/1 msitools:Tools tests [1;31mERROR         [0m  2.10s   exit status 1

Ok:                0   
Fail:              1   

Full log written to /build/msitools-0.106/build/meson-logs/testlog.txt
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.05 (Yarara), 26.05.20260914.c3eea5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zcqwwq108lzb92fggx0jaymdbb0b1lrb-source`

### Notify maintainers

@zimward 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592355
