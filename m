From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 01:44:15 +0000
Message-ID: <593345.c7180073563@nixpkgs.nixlore.dev>
In-Reply-To: <593345@nixpkgs.nixlore.dev>
References: <593345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593345#issuecomment-7180073563
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593345 --tests`
Commit: `18aa57eac521b3b9dd6a071a597530c2dc5ee4ac`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- transmission_4.tests.smoke-test (libtransmission_4.tests.smoke-test)

  :white_check_mark: 1 test built:

- transmission_4.tests.apparmor (libtransmission_4.tests.apparmor)

  :white_check_mark: 5 packages built:

- fragments
- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- transmission_4.tests.smoke-test (libtransmission_4.tests.smoke-test)
- transmission_4-qt

  :white_check_mark: 1 test built:

- transmission_4.tests.apparmor (libtransmission_4.tests.apparmor)

  :white_check_mark: 3 packages built:

- libtransmission_4
- transmission_4
- transmission_4-mac

---

transmission_4.tests.smoke-test
<pre>client1 # qemu-system-x86_64: terminating on signal 15 from pid 53 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
client1 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
[322.28s] kill QemuMachine (pid 54)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 54 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
client2 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
[322.34s] kill QemuMachine (pid 55)
router # qemu-system-x86_64: terminating on signal 15 from pid 55 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
router # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
[322.40s] kill QemuMachine (pid 56)
tracker # qemu-system-x86_64: terminating on signal 15 from pid 56 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
tracker # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
tracker # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
tracker # [2026-11-26T01:32:17Z INFO  virtiofsd] Client disconnected, shutting down
[322.47s] (finished: cleanup, in 0.27 seconds)</pre>

---

transmission_4.tests.smoke-test
<pre>router # [  317.830095] systemd[1]: miniupnpd.service: start operation timed out. Terminating.
router # [  317.833556] systemd[1]: miniupnpd.service: Failed with result &#x27;timeout&#x27;.
router # [  317.834335] systemd[1]: Failed to start MiniUPnP daemon.
router # [  317.836348] systemd[1]: Reached target Multi-User System.
router # [  317.861334] systemd[1]: Startup finished in 467ms (kernel) + 4.885s (initrd) + 5min 12.507s (userspace) = 5min 17.860s.
[326.58s] !!! Traceback (most recent call last):
[326.58s] !!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
[326.58s] !!!     router.wait_for_unit(&quot;miniupnpd&quot;)
[326.58s] !!!
[326.58s] !!! RequestedAssertionFailed: unit &quot;miniupnpd&quot; reached state &quot;failed&quot;
[326.58s] cleanup
[326.58s] kill QemuMachine (pid 51756)
client1 # qemu-system-aarch64: terminating on signal 15 from pid 51708 (&lt;unknown process&gt;)
[326.59s] kill QemuMachine (pid 51759)
client2 # qemu-system-aarch64: terminating on signal 15 from pid 51708 (&lt;unknown process&gt;)
[326.60s] kill QemuMachine (pid 51758)
router # qemu-system-aarch64: terminating on signal 15 from pid 51708 (&lt;unknown process&gt;)
[326.62s] kill QemuMachine (pid 51757)
tracker # qemu-system-aarch64: terminating on signal 15 from pid 51708 (&lt;unknown process&gt;)
[326.63s] (finished: cleanup, in 0.05 seconds)</pre>

transmission_4-qt
<pre>	184 - LT.IPCacheTest.globalSourceIPv6 (Skipped)
	187 - LT.LpdTest.CanAnnounceAndRead (Disabled)
	188 - LT.LpdTest.canMultiAnnounce (Disabled)
	189 - LT.LpdTest.DoesNotReannounceTooSoon (Disabled)
	338 - LT.RpcTest.wellFormedFreeSpace (Disabled)
	339 - LT.RpcTest.wellFormedLegacyFreeSpace (Disabled)
	418 - LT.TimerTest.restartWithDifferentInterval (Disabled)
	419 - LT.TimerTest.restartWithSameInterval (Disabled)
	420 - LT.TimerTest.repeatingThenSingleShot (Disabled)
	421 - LT.TimerTest.singleShotStop (Disabled)
	446 - LT.TorrentMetainfoTest.utf8Test (Skipped)
	567 - LT.WatchDir/WatchDirTest.retry/1-byte object &lt;00&gt; (Disabled)
	568 - LT.WatchDir/WatchDirTest.retry/1-byte object &lt;01&gt; (Disabled)

The following tests FAILED:
	622 - QT.add-data (Subprocess aborted)
	623 - QT.main-window (SEGFAULT)
	624 - QT.dbus-interop (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:94: test] Error 8</pre>
