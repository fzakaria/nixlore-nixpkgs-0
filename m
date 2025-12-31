From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Wed, 31 Dec 2025 11:48:27 +0000
Message-ID: <472563.c3702050236@nixpkgs.nixlore.dev>
In-Reply-To: <472563@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#issuecomment-3702050236
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472563 -p nixosTests.vaultwarden`
Commit: [`23c39a65ac99d58451ea8b157607dc464cd18bdf`](https://github.com/NixOS/nixpkgs/commit/23c39a65ac99d58451ea8b157607dc464cd18bdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23c39a65ac99d58451ea8b157607dc464cd18bdf..pull/472563/head))
Merge: [`472ec4294b44ff78b125e8a98242f39c440b58c4`](https://github.com/NixOS/nixpkgs/commit/472ec4294b44ff78b125e8a98242f39c440b58c4)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20618185639

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nixosTests.vaultwarden.mysql
- nixosTests.vaultwarden.postgresql
- nixosTests.vaultwarden.sqlite
- nixosTests.vaultwarden.sqlite-backup

---

Error logs: `x86_64-linux`

nixosTests.vaultwarden.mysql
<pre>server # [  158.513858] test-runner[1186]: WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:202:5
server # [  158.519624] test-runner[1186]: NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:555:5
server # [  158.523177] test-runner[1186]: dom.find/&lt;/&lt;@chrome://remote/content/shared/DOM.sys.mjs:136:16
server: output:
!!! Test &quot;use the web interface to sign up, log in, and save a password&quot; failed with error: &quot;command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     server.succeed(&quot;PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner&quot;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 31)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>

nixosTests.vaultwarden.postgresql
<pre>server # [  162.185221] test-runner[1182]: WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:202:5
server # [  162.189304] test-runner[1182]: NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:555:5
server # [  162.192572] test-runner[1182]: dom.find/&lt;/&lt;@chrome://remote/content/shared/DOM.sys.mjs:136:16
server: output:
!!! Test &quot;use the web interface to sign up, log in, and save a password&quot; failed with error: &quot;command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     server.succeed(&quot;PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner&quot;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 31)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

nixosTests.vaultwarden.sqlite
<pre>server # [  154.360731] test-runner[1037]: WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:202:5
server # [  154.364654] test-runner[1037]: NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:555:5
server # [  154.369496] test-runner[1037]: dom.find/&lt;/&lt;@chrome://remote/content/shared/DOM.sys.mjs:136:16
server: output:
!!! Test &quot;use the web interface to sign up, log in, and save a password&quot; failed with error: &quot;command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     server.succeed(&quot;PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner&quot;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
kill machine (pid 33)
vde_switch: EOF data port: Interrupted system call
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

nixosTests.vaultwarden.sqlite-backup
<pre>server # WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:202:5
server # NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:555:5
server # dom.find/&lt;/&lt;@chrome://remote/content/shared/DOM.sys.mjs:136:16
server #
server: output:
!!! Test &quot;Set up vaultwarden&quot; failed with error: &quot;command `PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     server.succeed(&quot;PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner&quot;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)
vde_switch: Caught signal 15, cleaning up and exiting
vde_switch: Could not remove ctl socket &#x27;/build/vde1.ctl&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nixosTests.vaultwarden.mysql
- nixosTests.vaultwarden.postgresql
- nixosTests.vaultwarden.sqlite
- nixosTests.vaultwarden.sqlite-backup

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- nixosTests.vaultwarden.mysql
- nixosTests.vaultwarden.postgresql
- nixosTests.vaultwarden.sqlite
- nixosTests.vaultwarden.sqlite-backup

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- nixosTests.vaultwarden.mysql
- nixosTests.vaultwarden.postgresql
- nixosTests.vaultwarden.sqlite
- nixosTests.vaultwarden.sqlite-backup
