From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark{,-frontend}: 1.2.1 -> 1.2.3
Date: Fri, 01 May 2026 17:47:14 +0000
Message-ID: <515487.c4360740489@nixpkgs.nixlore.dev>
In-Reply-To: <515487@nixpkgs.nixlore.dev>
References: <515487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515487#issuecomment-4360740489
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515487 --additional-package shelfmark.tests`
Commit: [`14f32bfbc250267272b44d94814fd33606499bfa`](https://github.com/NixOS/nixpkgs/commit/14f32bfbc250267272b44d94814fd33606499bfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14f32bfbc250267272b44d94814fd33606499bfa..pull/515487/head))
Merge: [`52a32da516ed74103334ef77f59361758c346595`](https://github.com/NixOS/nixpkgs/commit/52a32da516ed74103334ef77f59361758c346595)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25225486331

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shelfmark.tests.shelfmark

  :white_check_mark: 2 packages built:

- shelfmark
- shelfmark-frontend

---

Error logs: `x86_64-linux`

shelfmark.tests.shelfmark
<pre>machine # [   26.247539] shelfmark[1287]:     except TypeError, ValueError:
machine # [   26.251354] shelfmark[1287]:            ^^^^^^^^^^^^^^^^^^^^^
machine # [   26.254210] shelfmark[1287]: SyntaxError: multiple exception types must be parenthesized
machine # [   26.258330] shelfmark[1287]: [2026-05-01 17:46:50 +0000] [1287] [INFO] Worker exiting (pid: 1287)
machine # [   26.311485] shelfmark[1274]: [2026-05-01 17:46:50 +0000] [1274] [ERROR] Worker (pid:1287) exited with code 3
machine # [   26.318290] shelfmark[1274]: [2026-05-01 17:46:50 +0000] [1274] [ERROR] Shutting down: Master
machine # [   26.321625] shelfmark[1274]: [2026-05-01 17:46:50 +0000] [1274] [ERROR] Reason: Worker failed to boot.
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
kill QemuMachine (pid 12)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.13 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- shelfmark.tests.shelfmark

  :white_check_mark: 2 packages built:

- shelfmark
- shelfmark-frontend
