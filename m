From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.105.06808 -> 1.105.16954
Date: Fri, 17 Oct 2025 12:57:34 +0000
Message-ID: <452801.c3415503849@nixpkgs.nixlore.dev>
In-Reply-To: <452801@nixpkgs.nixlore.dev>
References: <452801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452801#issuecomment-3415503849
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452801 -p vscodium -p nixosTests.vscodium`
Commit: [`787081e932f20b668a4b6692fd901f84c8f10d08`](https://github.com/NixOS/nixpkgs/commit/787081e932f20b668a4b6692fd901f84c8f10d08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787081e932f20b668a4b6692fd901f84c8f10d08..pull/452801/head))
Merge: [`458fb2f5341b40fbc69aa6ebaec5c0c9cb6ded99`](https://github.com/NixOS/nixpkgs/commit/458fb2f5341b40fbc69aa6ebaec5c0c9cb6ded99)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18593169768

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.vscodium.wayland

  :white_check_mark: 1 test built:

- nixosTests.vscodium.xorg

  :white_check_mark: 1 package built:

- vscodium

---

Error logs: `x86_64-linux`

nixosTests.vscodium.wayland
<pre>  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 956, in get_screen_text_variants
    with self._managed_screenshot() as screenshot_path:
         ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 846, in _managed_screenshot
    self.send_monitor_command(f&quot;screendump {screenshot_path}&quot;)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 323, in send_monitor_command
    self.run_callbacks()
    ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 1250, in run_callbacks
    callback()
    ~~~~~~~~^^
  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 306, in check_polling_conditions
    condition.maybe_raise()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/8cydwk6gq6d948n95h9bddvx98wq4mql-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/polling_condition.py&quot;, line 66, in maybe_raise
    raise PollingConditionError(self.status_message(False))
test_driver.polling_condition.PollingConditionError: Polling condition failed: codium_running</pre>
