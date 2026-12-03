From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cosmic: remove stale dependencies
Date: Thu, 03 Dec 2026 16:01:13 +0000
Message-ID: <597085.c7384120517@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085#issuecomment-7384120517
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597085 --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin`
Commit: `9a65503dab1aa9bb653eedea8cf006c325fdc882`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.cosmic-autologin

  ✅ 2 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-noxwayland

  ✅ 8 packages built:

- cosmic-applets
- cosmic-files
- cosmic-viewer
- cosmic-initial-setup
- cosmic-greeter
- cosmic-store
- cosmic-bg
- cosmic-player

---

nixosTests.cosmic-autologin
<pre>16:00:36Z [ERROR] [L:199] The polkit authentication test failed
16:00:36Z [INFO] [L:213] ================================================================================
16:00:36Z [INFO] [L:214] Performing test to launch GUI applications
16:00:36Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
16:00:39Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
16:00:39Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
16:00:43Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
16:00:43Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
16:00:48Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
16:00:48Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/hg2qwqk0hab65xdcx4b6lkr4ifj7l6i1-empty-pdf&#x27;]
16:00:51Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
16:00:51Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
16:00:59Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
16:00:59Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
16:01:02Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
16:01:02Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
16:01:05Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

[118.53s] cleanup
[118.53s] (finished: cleanup, in 0.00 seconds)</pre>

Edit: The autologin is a known flaky test still sadly. We need to fix that finally.
