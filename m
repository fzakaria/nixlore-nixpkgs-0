From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: google-cloud-cpp
Date: Mon, 02 Mar 2026 07:17:56 +0000
Message-ID: <495726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495726
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#google-cloud-cpp

### Can Hydra reproduce this build failure?

Hydra failed to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/323365915

### Relevant log output
```console
google-cloud-cpp> [876/2669] Building CXX object google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/command_line_parsing.cc.o
google-cloud-cpp> FAILED: [code=1] google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/command_line_parsing.cc.o
google-cloud-cpp> /nix/store/l2kxahh5q18hfk4vdk2ag3yv7z9cj1n3-gcc-wrapper-15.2.0/bin/g++ -DGOOGLE_CLOUD_CPP_HAVE_GETRUSAGE=1 -DGOOGLE_CLOUD_CPP_HAVE_RUSAGE_THREAD=1 -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -Dgoogle_cloud_cpp_testing_EXPORTS -I/build/source -isystem /build/source/build -O3 -DNDEBUG -fPIC -Wall -Wextra -Wconversion -Wno-sign-conversion -MD -MT google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/command_line_parsing.cc.o -MF google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/command_line_parsing.cc.o.d -o google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/command_line_parsing.cc.o -c /build/source/google/cloud/testing_util/command_line_parsing.cc
google-cloud-cpp> /build/source/google/cloud/testing_util/command_line_parsing.cc: In function 'std::optional<bool> google::cloud::v2_44::testing_util::ParseBoolean(const std::string&)':
google-cloud-cpp> /build/source/google/cloud/testing_util/command_line_parsing.cc:64:8: error: 'transform' is not a member of 'std'
google-cloud-cpp>    64 |   std::transform(
google-cloud-cpp>       |        ^~~~~~~~~
google-cloud-cpp> [877/2669] Building CXX object google/cloud/storage/CMakeFiles/google_cloud_cpp_storage.dir/object_rewriter.cc.o
google-cloud-cpp> [878/2669] Building CXX object google/cloud/storage/CMakeFiles/google_cloud_cpp_storage.dir/object_write_stream.cc.o
google-cloud-cpp> [879/2669] Building CXX object google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/example_driver.cc.o
google-cloud-cpp> [880/2669] Building CXX object google/cloud/storage/CMakeFiles/google_cloud_cpp_storage.dir/oauth2/service_account_credentials.cc.o
google-cloud-cpp> [881/2669] Building CXX object google/cloud/storage/CMakeFiles/google_cloud_cpp_storage.dir/oauth2/google_credentials.cc.o
google-cloud-cpp> [882/2669] Building CXX object google/cloud/testing_util/CMakeFiles/google_cloud_cpp_testing.dir/integration_test.cc.o
google-cloud-cpp> [883/2669] Building CXX object google/cloud/storage/CMakeFiles/google_cloud_cpp_storage.dir/parallel_upload.cc.o
google-cloud-cpp> ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260301.d9ec3c9`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260226-dev_bcab3d5
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wspqaid7bplgvbp4k434cylf6dyagaqn-lix-2.95.0-pre20260226-dev_bcab3d5/share`
 - nixpkgs: `/nix/store/fj9s7swirmi8gr2qrgs7sb4dphii2ahx-source`

### Notify maintainers

@cpcloud
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495726
