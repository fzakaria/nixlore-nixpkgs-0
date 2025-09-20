From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `beets-minimal`
Date: Sat, 20 Sep 2025 14:22:08 +0000
Message-ID: <444652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444652
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```shell
$ nix build .#beetsPackages.alternatives
error: builder for '/nix/store/78kcxfk6wnrirqsls2b3n3yyk5rcpkf9-beets-2.4.0.drv' failed with exit code 1;
       last 25 log lines:
       > SKIPPED [1] test/test_util.py:128: fs is case sensitive
       > SKIPPED [1] test/test_util.py:94: unimplemented: #359
       > XFAIL test/plugins/test_bpd.py::BPDControlTest::test_implements_control
       > XFAIL test/plugins/test_bpd.py::BPDQueueTest::test_implements_queue
       > XFAIL test/plugins/test_bpd.py::BPDPlaylistsTest::test_cmd_playlistadd
       > XFAIL test/plugins/test_bpd.py::BPDDatabaseTest::test_implements_database
       > XFAIL test/plugins/test_bpd.py::BPDMountsTest::test_implements_mounts
       > XFAIL test/plugins/test_bpd.py::BPDStickerTest::test_implements_stickers
       > XFAIL test/plugins/test_bpd.py::BPDConnectionTest::test_tagtypes_mask
       > XFAIL test/plugins/test_bpd.py::BPDPartitionTest::test_implements_partitions
       > XFAIL test/plugins/test_bpd.py::BPDDeviceTest::test_implements_devices
       > XFAIL test/plugins/test_bpd.py::BPDReflectionTest::test_implements_reflection
       > XFAIL test/plugins/test_bpd.py::BPDPeersTest::test_implements_peers
       > FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_percent_margin - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_px_margin - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_minwidth - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced_and_resized - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_not_resized - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_and_scaled - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_but_not_scaled - RuntimeError: image cannot be obtained without artresizer backend
       > FAILED test/plugins/test_art.py::AlbumArtPerformOperationTest::test_resize - RuntimeError: image cannot be obtained without artresizer backend
       > = 11 failed, 1319 passed, 101 skipped, 1 deselected, 11 xfailed, 1 warning in 40.72s =
       For full logs, run:
         nix log /nix/store/78kcxfk6wnrirqsls2b3n3yyk5rcpkf9-beets-2.4.0.drv
error: 1 dependencies of derivation '/nix/store/3dsc2mkqf9cpiwcbi1kinq57q0mbbw2i-beets-alternatives-0.13.3.drv' failed to build
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

[beets.log](https://github.com/user-attachments/files/22441373/beets.log)

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `not found`

### Notify maintainers

@aszlig, @doronbehar, @lovesegfault, @montchr, @pjones 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444652
