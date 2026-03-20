From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.541.2 -> 2.541.3
Date: Fri, 20 Mar 2026 12:13:17 +0000
Message-ID: <501042.c4097595168@nixpkgs.nixlore.dev>
In-Reply-To: <501042@nixpkgs.nixlore.dev>
References: <501042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501042#issuecomment-4097595168
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501042 --additional-package jenkins.passthru.tests`
Commit: `f979c62edaca1a702c2454d70bb8038ac48f9227`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- jenkins.passthru.tests.jenkins-cli

  :white_check_mark: 2 packages built:

- jenkins
- jenkins.passthru.tests.jenkins

---

Error logs: `x86_64-linux`

jenkins.passthru.tests.jenkins-cli
<pre>machine # Content-Security-Policy-Report-Only: base-uri &#x27;none&#x27;; default-src &#x27;self&#x27;; form-action &#x27;self&#x27;; frame-ancestors &#x27;self&#x27;; img-src &#x27;self&#x27; data:; script-src &#x27;report-sample&#x27; &#x27;self&#x27; usage.jenkins.io; style-src &#x27;report-sample&#x27; &#x27;self&#x27; &#x27;unsafe-inline&#x27;;
machine # Date: Fri, 20 Mar 2026 12:11:52 GMT
machine # Server: Jetty(12.1.5)
machine # Vary: Accept-Encoding
machine # X-CLI-Error: Jenkins URL is not configured (set Jenkins URL in the configuration)
machine # X-Content-Type-Options: nosniff
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `jenkins-cli -auth admin:$(cat /var/lib/jenkins/secrets/initialAdminPassword)` failed (exit code 15)
cleanup
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>
