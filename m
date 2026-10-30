From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelfmark: 1.4.0 -> 1.5.1
Date: Fri, 30 Oct 2026 16:09:33 +0000
Message-ID: <579860.c6527443782@nixpkgs.nixlore.dev>
In-Reply-To: <579860@nixpkgs.nixlore.dev>
References: <579860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579860#issuecomment-6527443782
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579860 --additional-package shelfmark.tests`
Commit: `a9649efde08c0e02f2afa0b75d8f3ee9595bc284`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- shelfmark.tests.shelfmark

  ✅ 1 package built:

- shelfmark

---

shelfmark.tests.shelfmark
<pre>machine # [   38.058260] shelfmark[863]: [2026-10-30 16:09:29 +0000] [863] [INFO] Worker exiting (pid: 863)
machine #   0      0   0      0   0      0      0      0           00:06              0[   38.834124] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Worker (pid:863) exited with code 3.
machine # [   38.843368] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Shutting down: Master
machine # [   38.847960] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Reason: Worker failed to boot.
machine #
machine # curl: (56) Recv failure: Connection reset by peer
machine: output:
!!! Test &quot;Health endpoint responds&quot; failed with error: &quot;command `curl --fail http://localhost:8084/api/health` failed (exit code 56)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;curl --fail http://localhost:8084/api/health&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail http://localhost:8084/api/health` failed (exit code 56)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
machine # [2026-10-30T16:09:31Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-30T16:09:31Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-30T16:09:31Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.37 seconds)</pre>
