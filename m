From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 363.1 -> 364
Date: Wed, 01 Jul 2026 16:53:47 +0000
Message-ID: <532225.c4857960321@nixpkgs.nixlore.dev>
In-Reply-To: <532225@nixpkgs.nixlore.dev>
References: <532225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532225#issuecomment-4857960321
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532225`
Commit: `d54c86a323c49f967ea780b527f18e4d53992abc`
Run: https://github.com/lucasew/nixcfg/actions/runs/28533810528

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cockpit
- cockpit-files
- cockpit-machines
- cockpit-podman

---

### Re-run with `nixosTests.cockpit`

Run: https://github.com/lucasew/nixcfg/actions/runs/28535467480
Extra args: `--package nixosTests.cockpit`
Conclusion: **failure**

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532225 --package nixosTests.cockpit`
Commit: `d54c86a323c49f967ea780b527f18e4d53992abc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.cockpit

---

nixosTests.cockpit
<pre>server # [   39.313676] dbus-broker-launch[930]: Ready
server # [   39.383783] systemd[1]: Starting Time &amp; Date Service...
client # Traceback (most recent call last):
client #   File &quot;/run/current-system/sw/bin/selenium-script&quot;, line 80, in &lt;module&gt;
client #     assert &quot;Web console is running in limited access mode&quot; in driver.page_source
client #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
client # AssertionError
server # [   39.649725] systemd[1]: Started Time &amp; Date Service.
client: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     client.succeed(&#x27;PYTHONUNBUFFERED=1 selenium-script&#x27;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 selenium-script` failed (exit code 1)
cleanup
kill QemuMachine (pid 14)
client # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 15)
server # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.33 seconds)</pre>
