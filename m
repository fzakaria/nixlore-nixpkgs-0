From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] outline: 0.87.3 -> 0.87.4
Date: Fri, 19 Sep 2025 11:32:23 +0000
Message-ID: <444287.c3311846821@nixpkgs.nixlore.dev>
In-Reply-To: <444287@nixpkgs.nixlore.dev>
References: <444287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444287#issuecomment-3311846821
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444287 --additional-package outline.passthru.tests`
Commit: `16edd8604c9165531b63ef9991bb79ab9b76a91d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- outline.passthru.tests.basic-functionality

  :white_check_mark: 1 package built:

- outline

---

Error logs: `x86_64-linux`

outline.passthru.tests.basic-functionality
<pre>  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 246, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 204, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 11, in &lt;module&gt;
  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 749, in wait_for_open_port
    retry(port_is_open, timeout)
    ~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 102, in retry
    if fn(False):
       ~~^^^^^^^
  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 745, in port_is_open
    status, _ = self.execute(f&quot;nc -z {addr} {port}&quot;)
                ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/faamqzi4l9cwhqkkk833vayxf0sn4q34-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 530, in execute
    self.shell.send(b&quot;echo ${PIPESTATUS[0]}\n&quot;)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
BrokenPipeError: [Errno 32] Broken pipe</pre>
