From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.29.1 -> 1.30.0
Date: Thu, 10 Sep 2026 20:42:43 +0000
Message-ID: <561678.c5625167528@nixpkgs.nixlore.dev>
In-Reply-To: <561678@nixpkgs.nixlore.dev>
References: <561678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561678#issuecomment-5625167528
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561678 --additional-package nixosTests.freshrss.http-auth --additional-package nixosTests.freshrss.extensions --additional-package nixosTests.freshrss.caddy-sqlite --additional-package nixosTests.freshrss.pgsql --additional-package nixosTests.freshrss.none-auth --additional-package nixosTests.freshrss.nginx-sqlite`
Commit: `3cc3868455c3956efb8b64427f6489196ef01565`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nixosTests.freshrss.extensions
- nixosTests.freshrss.none-auth

  :white_check_mark: 4 tests built:

- nixosTests.freshrss.caddy-sqlite
- nixosTests.freshrss.http-auth
- nixosTests.freshrss.nginx-sqlite
- nixosTests.freshrss.pgsql

  :white_check_mark: 1 package built:

- freshrss

---

nixosTests.freshrss.extensions
<pre>machine: (finished: must succeed: curl --fail-with-body --silent http://localhost:80/i/?c=extension, in 0.14 seconds)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.06 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/jxzlaa07jwxl6f62sv92q4jcsw02k79s-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/jxzlaa07jwxl6f62sv92q4jcsw02k79s-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 194, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jxzlaa07jwxl6f62sv92q4jcsw02k79s-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 437, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jxzlaa07jwxl6f62sv92q4jcsw02k79s-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 395, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 10, in &lt;module&gt;
IndexError: list index out of range</pre>

nixosTests.freshrss.none-auth
<pre>machine: (finished: must succeed: curl --fail-with-body --silent http://localhost:80/i/, in 0.31 seconds)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.07 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/3gycnalwgpix76jjky7ljgh88gwgdb0l-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/3gycnalwgpix76jjky7ljgh88gwgdb0l-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 194, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3gycnalwgpix76jjky7ljgh88gwgdb0l-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 437, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3gycnalwgpix76jjky7ljgh88gwgdb0l-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 395, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
AssertionError: FreshRSS stream page didn&#x27;t load successfully</pre>
