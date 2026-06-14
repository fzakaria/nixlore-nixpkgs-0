From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 2.0.15 -> 2.1.0
Date: Sun, 14 Jun 2026 20:36:13 +0000
Message-ID: <529739.c4702977542@nixpkgs.nixlore.dev>
In-Reply-To: <529739@nixpkgs.nixlore.dev>
References: <529739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529739#issuecomment-4702977542
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529739 --additional-package nixosTests.syncthing-relay --additional-package nixosTests.syncthing-folders --additional-package nixosTests.syncthing-guiPassword --additional-package nixosTests.syncthing-many-devices --additional-package nixosTests.syncthing --additional-package nixosTests.syncthing-defaults --additional-package nixosTests.syncthing-guiPasswordFile --additional-package nixosTests.syncthing-init --additional-package nixosTests.syncthing-no-settings`
Commit: `a22e20d775005c5d1ad847b8f33f129d7aa963ff`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.syncthing-init

  :white_check_mark: 7 tests built:

- nixosTests.syncthing
- nixosTests.syncthing-defaults
- nixosTests.syncthing-guiPassword
- nixosTests.syncthing-guiPasswordFile
- nixosTests.syncthing-many-devices
- nixosTests.syncthing-no-settings
- nixosTests.syncthing-relay

  :white_check_mark: 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray
- syncthingtray-minimal

---

nixosTests.syncthing-init
<pre>machine: (finished: must succeed: cat /var/lib/syncthing/.config/syncthing/config.xml, in 0.02 seconds)
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.09 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/vh60lx6hj0a4m64b4jzfw6ah5ycagj9w-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/vh60lx6hj0a4m64b4jzfw6ah5ycagj9w-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 183, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/vh60lx6hj0a4m64b4jzfw6ah5ycagj9w-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 434, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/vh60lx6hj0a4m64b4jzfw6ah5ycagj9w-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 392, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
AssertionError</pre>

The failed test is fixed in: #531772
