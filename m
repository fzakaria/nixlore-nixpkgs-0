From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: 1.4.3 -> 1.5.1
Date: Sat, 28 Feb 2026 20:22:41 +0000
Message-ID: <491089.c3977723920@nixpkgs.nixlore.dev>
In-Reply-To: <491089@nixpkgs.nixlore.dev>
References: <491089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491089#issuecomment-3977723920
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491089 -p nixosTests.curl-impersonate`
Commit: [`a3eb4c705a45a510d17267d1b8cf36f4c7bb2a3b`](https://github.com/NixOS/nixpkgs/commit/a3eb4c705a45a510d17267d1b8cf36f4c7bb2a3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3eb4c705a45a510d17267d1b8cf36f4c7bb2a3b..pull/491089/head))
Merge: [`cb917ea9b33ceb9646eb65f310eac28562fba976`](https://github.com/NixOS/nixpkgs/commit/cb917ea9b33ceb9646eb65f310eac28562fba976)

Logs: https://github.com/GGG-KILLER/nixpkgs-review-gha/actions/runs/22527401876

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.curl-impersonate

---

Error logs: `x86_64-linux`

nixosTests.curl-impersonate
<pre>FAILED test_impersonate.py::test_tls_client_hello[minicurl-env_vars39-libcurl-impersonate-chrome_119.0.6045.199_macOS]
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
=========== 1 failed, 39 passed, 63 deselected in 220.66s (0:03:40) ============

!!! Test &quot;Run curl-impersonate tests&quot; failed with error: &quot;command `/nix/store/kk1nr63r3a68mikcwn2lcgqnwy1i85fw-curl-impersonate-test` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 14, in &lt;module&gt;
!!!     curl.succeed(&quot;/nix/store/kk1nr63r3a68mikcwn2lcgqnwy1i85fw-curl-impersonate-test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/kk1nr63r3a68mikcwn2lcgqnwy1i85fw-curl-impersonate-test` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 32)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.curl-impersonate

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- nixosTests.curl-impersonate

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- nixosTests.curl-impersonate
