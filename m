From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: envoy
Date: Wed, 31 Dec 2025 18:03:06 +0000
Message-ID: <475686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475686
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Note: I'm on master, not unstable. Command to repro:`nix build .#envoy.deps`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Fetching https://github.com/...pot_21.0.2_13.tar.gz; 117.4 MiB (59.1%) 26s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 7s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 7s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 62s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 120.6 MiB (60.8%) 26s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 7s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 7s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 124.3 MiB (62.6%) 26s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 8s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 131.8 MiB (66.4%) 26s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 8s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 136.0 MiB (68.5%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 8s
INFO: Repository rules_jvm_external~~maven~unpinned_rules_jvm_external_deps instantiated at:
  <builtin>: in <toplevel>
Repository rule coursier_fetch defined at:
  /build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl:1271:33: in <toplevel>
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 136.0 MiB (68.5%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
    Fetching ...l_deps; Resolving and fetching the transitive closure of 5 art\
ifact(s).. 8s
INFO: repository @@rules_jvm_external~~maven~unpinned_rules_jvm_external_deps' used the following cache hits instead of downloading the corresponding file.
 * Hash 'af986793a515d500ab2d35f8d2aecd656e764504b789b66d7e1a0b727a124c44' for https://github.com/stedolan/jq/releases/download/jq-1.6/jq-linux64
If the definition of 'repository @@rules_jvm_external~~maven~unpinned_rules_jvm_external_deps' was updated, verify that the hashes were also updated.
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 136.0 MiB (68.5%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
ERROR: /build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl:840:13: An error occurred during the fetch of repository 'rules_jvm_external~~maven~unpinned_rules_jvm_external_deps':
   Traceback (most recent call last):
        File "/build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl", line 909, column 38, in _coursier_fetch_impl
                dep_tree = make_coursier_dep_tree(
        File "/build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl", line 840, column 13, in make_coursier_dep_tree
                fail("Error while fetching artifact with coursier: " + exec_result.stderr)
Error in fail: Error while fetching artifact with coursier: 
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 136.0 MiB (68.5%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 140.1 MiB (70.6%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 8s
INFO: Repository rules_jvm_external~~maven~maven instantiated at:
  <builtin>: in <toplevel>
Repository rule coursier_fetch defined at:
  /build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl:1271:33: in <toplevel>
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 140.1 MiB (70.6%) 27s
    Fetching ...~maven; Resolving and fetching the transitive closure of 9 art\
ifact(s).. 9s
ERROR: /build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl:840:13: An error occurred during the fetch of repository 'rules_jvm_external~~maven~maven':
   Traceback (most recent call last):
        File "/build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl", line 909, column 38, in _coursier_fetch_impl
                dep_tree = make_coursier_dep_tree(
        File "/build/.cache/bazel/_bazel_nix/ca1d4f172ed5b9fef48cd3582a1d4e07/external/rules_jvm_external~/coursier.bzl", line 840, column 13, in make_coursier_dep_tree
                fail("Error while fetching artifact with coursier: " + exec_result.stderr)
Error in fail: Error while fetching artifact with coursier: 
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 63s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 144.0 MiB (72.5%) 27s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 64s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 148.1 MiB (74.6%) 27s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 64s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 157.0 MiB (79.1%) 28s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 64s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 161.3 MiB (81.3%) 28s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 166.5 MiB (83.9%) 28s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 171.3 MiB (86.3%) 28s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 181.2 MiB (91.3%) 29s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 186.4 MiB (93.9%) 29s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 66s
    Fetching https://github.com/...pot_21.0.2_13.tar.gz; 191.9 MiB (96.7%) 29s
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 66s
    Fetching ...pc64le; Extracting OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.2\
_13.tar.gz
Computing main repo mapping: 
    Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 67s
    Fetching ...pc64le; Extracting OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.2\
_13.tar.gz
ERROR: Error while fetching artifact with coursier: 
Computing main repo mapping: 

error: Cannot build '/nix/store/6f6pfdfrgxyfal914hfym89fi4cayfz9-envoy-1.36.2-deps.tar.gz.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/ws5s9pdnllkbfgiiblkb23dfxf419qwi-envoy-1.36.2-deps.tar.gz
       Last 25 log lines:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
       >     Fetching https://github.com/...pot_21.0.2_13.tar.gz; 166.5 MiB (83.9%) 28s
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
       >     Fetching https://github.com/...pot_21.0.2_13.tar.gz; 171.3 MiB (86.3%) 28s
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
       >     Fetching https://github.com/...pot_21.0.2_13.tar.gz; 181.2 MiB (91.3%) 29s
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 65s
       >     Fetching https://github.com/...pot_21.0.2_13.tar.gz; 186.4 MiB (93.9%) 29s
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 66s
       >     Fetching https://github.com/...pot_21.0.2_13.tar.gz; 191.9 MiB (96.7%) 29s
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 66s
       >     Fetching ...pc64le; Extracting OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.2\
       > _13.tar.gz
       > Computing main repo mapping:
       >     Fetching ...rules_java~~toolchains~remotejdk21_linux_ppc64le; starting 67s
       >     Fetching ...pc64le; Extracting OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.2\
       > _13.tar.gz
       > ERROR: Error while fetching artifact with coursier:
       > Computing main repo mapping:
       > 
       For full logs, run:
         nix log /nix/store/6f6pfdfrgxyfal914hfym89fi4cayfz9-envoy-1.36.2-deps.tar.gz.drv
```
### Additional context

_No response_

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

@lukegb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475686
