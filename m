From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.28.1 -> 1.29.0
Date: Sun, 10 May 2026 21:03:49 +0000
Message-ID: <518834.c4416342572@nixpkgs.nixlore.dev>
In-Reply-To: <518834@nixpkgs.nixlore.dev>
References: <518834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518834#issuecomment-4416342572
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518834 --additional-package nixosTests.freshrss.none-auth --additional-package nixosTests.freshrss.http-auth --additional-package nixosTests.freshrss.caddy-sqlite --additional-package nixosTests.freshrss.extensions --additional-package nixosTests.freshrss.pgsql --additional-package nixosTests.freshrss.nginx-sqlite`
Commit: `e40de312a2fac5ca88a2f0deda3bfc0f4ec903ea`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.freshrss.none-auth

  :white_check_mark: 5 tests built:

- nixosTests.freshrss.caddy-sqlite
- nixosTests.freshrss.extensions
- nixosTests.freshrss.http-auth
- nixosTests.freshrss.nginx-sqlite
- nixosTests.freshrss.pgsql

  :white_check_mark: 1 package built:

- freshrss

---

Error logs: `x86_64-linux`

nixosTests.freshrss.none-auth
<pre>machine: (finished: must succeed: curl --fail-with-body --silent http://localhost:80/i/, in 0.20 seconds)
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.07 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/706xn23vv32z8zh6cv581p62jnn0zsj8-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/706xn23vv32z8zh6cv581p62jnn0zsj8-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 183, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/706xn23vv32z8zh6cv581p62jnn0zsj8-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 434, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/706xn23vv32z8zh6cv581p62jnn0zsj8-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 392, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
AssertionError: FreshRSS stream page didn&#x27;t load successfully</pre>
