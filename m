From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Sun, 14 Dec 2025 19:14:29 +0000
Message-ID: <469082.c3651844963@nixpkgs.nixlore.dev>
In-Reply-To: <469082@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#issuecomment-3651844963
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469082`
Commit: [`51c94d36766eb8807d59f34eba453ec6d6b394c8`](https://github.com/NixOS/nixpkgs/commit/51c94d36766eb8807d59f34eba453ec6d6b394c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51c94d36766eb8807d59f34eba453ec6d6b394c8..pull/469082/head))
Merge: [`addf2c950fbda5bf7e02ae8d6d2b8f79b38f1a05`](https://github.com/NixOS/nixpkgs/commit/addf2c950fbda5bf7e02ae8d6d2b8f79b38f1a05)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/20212234914

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- projtlauncher
- projtlauncher-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- projtlauncher
- projtlauncher-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- projtlauncher
- projtlauncher-unwrapped

---

Error logs: `x86_64-darwin`

projtlauncher-unwrapped
<pre>QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 is initially enabled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled again.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got back to its initial state.
PASS   : ResourceFolderModelTest::test_enable_disable()
PASS   : ResourceFolderModelTest::cleanupTestCase()
Totals: 5 passed, 1 failed, 0 skipped, 0 blacklisted, 11757ms
********* Finished testing of ResourceFolderModelTest *********

95% tests passed, 1 tests failed out of 22

Total Test time (real) =  17.84 sec

The following tests FAILED:
	  7 - ResourceFolderModel (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /nix/build/nix-26123-3382418884/source/build &amp;&amp; /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/bin/ctest
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- projtlauncher
- projtlauncher-unwrapped

---

Error logs: `aarch64-darwin`

projtlauncher-unwrapped
<pre>QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 is initially enabled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled again.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got back to its initial state.
PASS   : ResourceFolderModelTest::test_enable_disable()
PASS   : ResourceFolderModelTest::cleanupTestCase()
Totals: 5 passed, 1 failed, 0 skipped, 0 blacklisted, 12087ms
********* Finished testing of ResourceFolderModelTest *********

95% tests passed, 1 tests failed out of 22

Total Test time (real) =  12.36 sec

The following tests FAILED:
	  7 - ResourceFolderModel (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /nix/build/nix-6852-1963403045/source/build &amp;&amp; /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/bin/ctest
ninja: build stopped: subcommand failed.</pre>
