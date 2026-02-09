From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: 9.3.0 -> 9.3.1
Date: Mon, 09 Feb 2026 01:13:56 +0000
Message-ID: <488439.c3868780361@nixpkgs.nixlore.dev>
In-Reply-To: <488439@nixpkgs.nixlore.dev>
References: <488439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488439#issuecomment-3868780361
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488439 -p nixosTests.kmscon`
Commit: [`27576ae8b9ced6bcc9064f397679c64160234dd9`](https://github.com/NixOS/nixpkgs/commit/27576ae8b9ced6bcc9064f397679c64160234dd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27576ae8b9ced6bcc9064f397679c64160234dd9..pull/488439/head))
Merge: [`a039a7e3320de6a5d7a56a9ce22110db669f94a6`](https://github.com/NixOS/nixpkgs/commit/a039a7e3320de6a5d7a56a9ce22110db669f94a6)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21808442847

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.kmscon

---

Error logs: `x86_64-linux`

nixosTests.kmscon
<pre>machine: (finished: sending keys &#x27;foobar\n&#x27;, in 0.07 seconds)
machine: waiting for alice@machine to appear on screen
machine # [  913.076888] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  913.178980] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  913.181305] systemd[1]: Finished Cleanup of Temporary Directories.
machine: Last OCR attempt failed. Text was: [&#x27;machine login\n\x0c&#x27;, &#x27;machine login: |\n\x0c&#x27;, &#x27;machine login: |\n\x0c&#x27;]
!!! Test &quot;ensure we can open a tty&quot; failed with error: &quot;action timed out after 914.31 seconds (timeout=900)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 9, in &lt;module&gt;
!!!     machine.wait_for_text(&quot;alice@machine&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 914.31 seconds (timeout=900)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>
