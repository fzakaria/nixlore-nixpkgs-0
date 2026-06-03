From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.12.6 -> 0.12.7; fix build
Date: Wed, 03 Jun 2026 07:58:44 +0000
Message-ID: <526840.c4610254910@nixpkgs.nixlore.dev>
In-Reply-To: <526840@nixpkgs.nixlore.dev>
References: <526840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526840#issuecomment-4610254910
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526840 -a pixelfed.passthru.tests`
Commit: [`ecb1154d0fecd7631983cf59df73c0de121235a1`](https://github.com/NixOS/nixpkgs/commit/ecb1154d0fecd7631983cf59df73c0de121235a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecb1154d0fecd7631983cf59df73c0de121235a1..pull/526840/head))
Merge: [`5f227c224b393d9f16b0aa527b92932e8d2ec2c9`](https://github.com/NixOS/nixpkgs/commit/5f227c224b393d9f16b0aa527b92932e8d2ec2c9)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26870615756

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pixelfed
- pixelfed.passthru.tests.standard

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pixelfed.passthru.tests.standard

  :white_check_mark: 1 package built:

- pixelfed

---

Error logs: `aarch64-linux`

pixelfed.passthru.tests.standard
<pre>server # [  715.247247] pixelfed-data-setup-start[2551]:  125000/128769 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░]  97%
server # [  716.965408] pixelfed-data-setup-start[2551]:  126000/128769 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░]  97%
server # [  719.298720] pixelfed-data-setup-start[2551]:  127000/128769 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░]  98%
server # [  720.793566] pixelfed-data-setup-start[2551]:  128000/128769 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓░]  99%
server # [  720.798258] pixelfed-data-setup-start[2551]:  128769/128769 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓] 100%
server # [  720.799617] pixelfed-data-setup-start[2551]: Successfully imported 128769 entries!
server # [  749.317669] pixelfed-data-setup-start[4340]: Instance actor succesfully generated. You do not need to run this command again.
server # [  783.774748] pixelfed-data-setup-start[4504]:    INFO  Encryption keys generated successfully.
server # [  818.838089] pixelfed-data-setup-start[4697]:    INFO  Routes cached successfully.
server # [  876.456642] pixelfed-data-setup-start[4909]:    INFO  Blade templates cached successfully.
server # [  900.139786] systemd[1]: Starting Cleanup of Temporary Directories...
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
!!!     server.wait_for_unit(&quot;phpfpm-pixelfed.service&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 901.19 seconds (timeout=900)
cleanup
kill QemuMachine (pid 12)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.09 seconds)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pixelfed

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pixelfed
