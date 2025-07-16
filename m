From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: radiotray-ng
Date: Wed, 16 Jul 2025 10:40:12 +0000
Message-ID: <425752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425752
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p radiotray-ng`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/0l82gj13kxwrjs65jcl6p1hkapkbak57-radiotray-ng-0.2.8.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
       > In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
       > make[2]: *** [tests/CMakeFiles/event_bus_utests.dir/build.make:79: tests/CMakeFiles/event_bus_utests.dir/event_bus_test.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:689: tests/CMakeFiles/event_bus_utests.dir/all] Error 2
       > make[2]: *** [tests/CMakeFiles/ds_decoder_utests.dir/build.make:79: tests/CMakeFiles/ds_decoder_utests.dir/ds_decoder_test.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:794: tests/CMakeFiles/ds_decoder_utests.dir/all] Error 2
       > [ 84%] Linking CXX executable ../../playlist_runner
       > [ 84%] Built target rtng-bookmark-editor
       > make[2]: *** [tests/CMakeFiles/xspf_decoder_utests.dir/build.make:79: tests/CMakeFiles/xspf_decoder_utests.dir/xspf_decoder_test.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:654: tests/CMakeFiles/xspf_decoder_utests.dir/all] Error 2
       > In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
       > /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
       > [ 84%] Built target playlist_runner
       > make[2]: *** [tests/CMakeFiles/bookmarks_utests.dir/build.make:79: tests/CMakeFiles/bookmarks_utests.dir/bookmarks_test.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:724: tests/CMakeFiles/bookmarks_utests.dir/all] Error 2
       > make[2]: *** [tests/CMakeFiles/config_utests.dir/build.make:79: tests/CMakeFiles/config_utests.dir/config_test.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:759: tests/CMakeFiles/config_utests.dir/all] Error 2
       > [ 85%] Linking CXX executable ../../radiotray-ng
       > [ 85%] Built target radiotray-ng
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/0l82gj13kxwrjs65jcl6p1hkapkbak57-radiotray-ng-0.2.8.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425752
