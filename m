From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 03:28:50 +0000
Message-ID: <469082.c3652736513@nixpkgs.nixlore.dev>
In-Reply-To: <469082@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#issuecomment-3652736513
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469082`
Commit: [`f04d37664af42890c80bef83c787b451b47294d1`](https://github.com/NixOS/nixpkgs/commit/f04d37664af42890c80bef83c787b451b47294d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f04d37664af42890c80bef83c787b451b47294d1..pull/469082/head))
Merge: [`bb9744926dc650e0a6b5d200d1cd9bdfa3bc91ef`](https://github.com/NixOS/nixpkgs/commit/bb9744926dc650e0a6b5d200d1cd9bdfa3bc91ef)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/20219187381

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
<pre>[105/594] Generating ui_ModrinthPage.h
[106/594] Generating ui_CustomCommands.h
[107/594] Generating ui_EnvironmentVariables.h
[108/594] Generating ui_InfoFrame.h
[109/594] Generating ui_ModFilterWidget.h
[110/594] Generating ui_SubTaskProgressBar.h
[111/594] Generating ui_AppearanceWidget.h
[112/594] Generating ui_JavaSettingsWidget.h
[113/594] Generating ui_MinecraftSettingsWidget.h
[114/594] Generating ui_BackupDialog.h
[115/594] Generating ui_CopyInstanceDialog.h
[116/594] Generating ui_CreateShortcutDialog.h
[117/594] Generating ui_ProfileSetupDialog.h
[118/594] Generating ui_ProgressDialog.h
[119/594] Generating ui_NewInstanceDialog.h
FAILED: [code=139] launcher/ui_NewInstanceDialog.h /nix/build/nix-13522-3906898835/source/build/launcher/ui_NewInstanceDialog.h
cd /nix/build/nix-13522-3906898835/source/build/launcher &amp;&amp; /nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/libexec/uic -o /nix/build/nix-13522-3906898835/source/build/launcher/ui_NewInstanceDialog.h /nix/build/nix-13522-3906898835/source/launcher/ui/dialogs/NewInstanceDialog.ui
[120/594] Generating ui_NewComponentDialog.h
[121/594] Generating ui_NewsDialog.h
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
Totals: 5 passed, 1 failed, 0 skipped, 0 blacklisted, 11472ms
********* Finished testing of ResourceFolderModelTest *********

95% tests passed, 1 tests failed out of 22

Total Test time (real) =  11.74 sec

The following tests FAILED:
	  7 - ResourceFolderModel (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /nix/build/nix-6813-678218056/source/build &amp;&amp; /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/bin/ctest
ninja: build stopped: subcommand failed.</pre>
