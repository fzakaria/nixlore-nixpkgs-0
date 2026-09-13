From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.29.1 -> 1.30.0
Date: Sun, 13 Sep 2026 19:01:32 +0000
Message-ID: <561678.r5191826196@nixpkgs.nixlore.dev>
In-Reply-To: <561678@nixpkgs.nixlore.dev>
References: <561678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561678#pullrequestreview-5191826196
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test failures do not seems to be related to the upgrade.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561678 --additional-package freshrss.tests`
Commit: `3cc3868455c3956efb8b64427f6489196ef01565`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- freshrss.tests.freshrss.none-auth
- freshrss.tests.freshrss.extensions

  ✅ 4 tests built:

- freshrss.tests.freshrss.nginx-sqlite
- freshrss.tests.freshrss.http-auth
- freshrss.tests.freshrss.caddy-sqlite
- freshrss.tests.freshrss.pgsql

  ✅ 1 package built:

- freshrss

---

freshrss.tests.freshrss.none-auth
<pre>machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
machine # [2026-09-13T18:57:44Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-13T18:57:44Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-13T18:57:44Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.12 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/q8bka5k1zvss9dd482k8ivsflp9lkmxw-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/q8bka5k1zvss9dd482k8ivsflp9lkmxw-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 194, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/q8bka5k1zvss9dd482k8ivsflp9lkmxw-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 437, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/q8bka5k1zvss9dd482k8ivsflp9lkmxw-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 395, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
AssertionError: FreshRSS stream page didn&#x27;t load successfully</pre>

freshrss.tests.freshrss.extensions
<pre>machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
machine # [2026-09-13T18:58:24Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-13T18:58:24Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-13T18:58:24Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.13 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/qxkjsq8fbcr4y9r0sn1x4nwixdbj4w4q-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/qxkjsq8fbcr4y9r0sn1x4nwixdbj4w4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 194, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/qxkjsq8fbcr4y9r0sn1x4nwixdbj4w4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 437, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/qxkjsq8fbcr4y9r0sn1x4nwixdbj4w4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 395, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 10, in &lt;module&gt;
IndexError: list index out of range</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
