From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.0 -> 9.3.1, test `$TERM`
Date: Mon, 09 Feb 2026 01:38:57 +0000
Message-ID: <488538.c3868837183@nixpkgs.nixlore.dev>
In-Reply-To: <488538@nixpkgs.nixlore.dev>
References: <488538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488538#issuecomment-3868837183
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488538 -p kmscon -p nixosTests.kmscon`
Commit: [`c7df04ed4a23afb175739d5ff0dab221acf77662`](https://github.com/NixOS/nixpkgs/commit/c7df04ed4a23afb175739d5ff0dab221acf77662) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7df04ed4a23afb175739d5ff0dab221acf77662..pull/488538/head))
Merge: [`4d24ddcc8557eadfe328bb3927a00ed18ad363f1`](https://github.com/NixOS/nixpkgs/commit/4d24ddcc8557eadfe328bb3927a00ed18ad363f1)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21809112832

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.kmscon

  :white_check_mark: 1 package built:

- kmscon

---

Error logs: `x86_64-linux`

nixosTests.kmscon
<pre>machine: sending keys &#x27;foobar\n&#x27;
machine: (finished: sending keys &#x27;foobar\n&#x27;, in 0.07 seconds)
machine: waiting for alice@machine to appear on screen
machine # [  919.685406] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  919.847210] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  919.850890] systemd[1]: Finished Cleanup of Temporary Directories.
machine: Last OCR attempt failed. Text was: [&#x27;machine login\n\x0c&#x27;, &#x27;machine login: |\n\x0c&#x27;, &#x27;machine login: |\n\x0c&#x27;]
!!! Test &quot;ensure we can open a tty&quot; failed with error: &quot;action timed out after 908.59 seconds (timeout=900)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 9, in &lt;module&gt;
!!!     machine.wait_for_text(&quot;alice@machine&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 908.59 seconds (timeout=900)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
