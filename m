From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rosec: mark wasm providers as broken
Date: Mon, 07 Sep 2026 22:30:23 +0000
Message-ID: <559492.c5576231215@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492#issuecomment-5576231215
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559492 --additional-package nixosTests.rosec`
Commit: `14f2e0b3027bc045368fadb3440cdd7c958157ef`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.rosec

  :white_check_mark: 1 package built:

- rosecFull

---

Error logs: `x86_64-linux`

nixosTests.rosec
<pre>!!! Test &quot;rosecFull wasm providers are discovered&quot; failed with error: &quot;bitwarden-pm provider not discovered&quot;
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.07 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/wqwvv2w9ih8r1f0lsa0h3fqf91nblq7g-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/wqwvv2w9ih8r1f0lsa0h3fqf91nblq7g-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 194, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/wqwvv2w9ih8r1f0lsa0h3fqf91nblq7g-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 437, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/wqwvv2w9ih8r1f0lsa0h3fqf91nblq7g-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 395, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 21, in &lt;module&gt;
AssertionError: bitwarden-pm provider not discovered</pre>
