From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix}: remove unused boehmgc-coroutine-sp-fallback.patch, nix: skip more flaky tests on aarch64-darwin
Date: Mon, 19 Jan 2026 20:21:38 +0000
Message-ID: <481478.c3769998685@nixpkgs.nixlore.dev>
In-Reply-To: <481478@nixpkgs.nixlore.dev>
References: <481478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481478#issuecomment-3769998685
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481478 --additional-package nixVersions.stable.tests --additional-package nixVersions.latest.tests`
Commit: `3db033dd7ee230a5d440ad6fa0fafbc55f212bbd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixVersions.latest.tests.upgrade (nixVersions.stable.tests.upgrade)

  :white_check_mark: 48 packages built:

- attic-client
- devenv
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- nix-du
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-inspect
- nix-plugins
- nix-serve-ng
- nix-unit
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.latest.tests.misc (nixVersions.stable.tests.misc)
- nixVersions.latest.tests.nixi686
- nixVersions.latest.tests.nixi686.dev
- nixVersions.latest.tests.nixi686.doc
- nixVersions.latest.tests.nixi686.man
- nixVersions.latest.tests.nixpkgs-lib
- nixVersions.latest.tests.pkg-config
- nixVersions.latest.tests.simpleUefiSystemdBoot (nixVersions.stable.tests.simpleUefiSystemdBoot)
- nixVersions.latest.tests.srcVersion
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.stable.tests.nix-fallback-paths
- nixVersions.stable.tests.nixi686
- nixVersions.stable.tests.nixi686.dev
- nixVersions.stable.tests.nixi686.doc
- nixVersions.stable.tests.nixi686.man
- nixVersions.stable.tests.nixpkgs-lib
- nixVersions.stable.tests.pkg-config
- nixVersions.stable.tests.srcVersion
- nixd
- nixf
- nixf-diagnose
- nixf.dev
- nixt
- nixt.dev
- tests.lib-tests

---

Error logs: `x86_64-linux`

nixVersions.latest.tests.upgrade
<pre>kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/cqzdgngsxhz6dxdcqjsicn0lchdc7w69-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/cqzdgngsxhz6dxdcqjsicn0lchdc7w69-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 162, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/cqzdgngsxhz6dxdcqjsicn0lchdc7w69-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 246, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/cqzdgngsxhz6dxdcqjsicn0lchdc7w69-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 204, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 17, in &lt;module&gt;
Exception: Couldn&#x27;t find new version in output: nix (Nix) 2.33.1+1
</pre>
