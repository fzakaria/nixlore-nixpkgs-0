From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] livebook: 0.19.11 -> 0.19.12
Date: Wed, 09 Dec 2026 16:37:52 +0000
Message-ID: <599880.c7558489639@nixpkgs.nixlore.dev>
In-Reply-To: <599880@nixpkgs.nixlore.dev>
References: <599880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599880#issuecomment-7558489639
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599880 --additional-package livebook.tests`
Commit: `785cf1b716635d51117de25eb514880a15c958a1`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- livebook.tests.livebook-service

  ✅ 6 packages built:

- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook

---

livebook.tests.livebook-service
<pre>machine # [   75.754710] systemd[870]: Reached target Main User Target.
machine # [   75.805419] systemd[870]: Startup finished in 3.274s.
machine # [   75.849208] sudo[889]: pam_unix(sudo:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   76.002062] sudo[889]: pam_unix(sudo:session): session closed for user alice
[81.61s] machine: (finished: waiting for success: XDG_RUNTIME_DIR=/run/user/1000 sudo --preserve-env=XDG_RUNTIME_DIR -u alice systemctl --user is-active livebook.service, in 6.16 seconds)
??? Warning (UserWarning): wait_for_open_port(): passing a bare int/float as a duration is deprecated. Use datetime.timedelta instead.
    File &quot;/nix/store/93pjxffx41k1i5bpkgvnacbq0gvmzxyv-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/duration.py&quot;, line 61
[81.61s] machine: waiting for TCP port 20123 on localhost
[92.08s] !!! Traceback (most recent call last):
[92.08s] !!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
[92.08s] !!!     machine.wait_for_open_port(20123, timeout=10)
[92.08s] !!!
[92.08s] !!! RequestedAssertionFailed: action timed out after 10.46 seconds (timeout=10.0)
[92.08s] cleanup
[92.08s] kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 45 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
machine # [2026-12-09T16:37:50Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-09T16:37:50Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-09T16:37:50Z INFO  virtiofsd] Client disconnected, shutting down
[92.13s] (finished: cleanup, in 0.05 seconds)</pre>
