From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 01:27:49 +0000
Message-ID: <495515.c3981536054@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-3981536054
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495515 -p sing-box -p nixosTests.sing-box`
Commit: [`29d635b7ecc78c51c42104b2ac6fc1946b8cc029`](https://github.com/NixOS/nixpkgs/commit/29d635b7ecc78c51c42104b2ac6fc1946b8cc029) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29d635b7ecc78c51c42104b2ac6fc1946b8cc029..pull/495515/head))
Merge: [`e549ffaabfbc32b223d2a0f93ccf8794ff94e1e5`](https://github.com/NixOS/nixpkgs/commit/e549ffaabfbc32b223d2a0f93ccf8794ff94e1e5)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22556779692

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.05 seconds)
vde_switch: Caught signal 15, cleaning up and exiting
Traceback (most recent call last):
  File &quot;/nix/store/1v3wmv7pab1wcyfwcr1i491n1an1496n-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/1v3wmv7pab1wcyfwcr1i491n1an1496n-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 162, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1v3wmv7pab1wcyfwcr1i491n1an1496n-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 246, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1v3wmv7pab1wcyfwcr1i491n1an1496n-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 204, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 49, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 13, in test_curl
AssertionError</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sing-box
