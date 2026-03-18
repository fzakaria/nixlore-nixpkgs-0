From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.541.2 -> 2.541.3
Date: Wed, 18 Mar 2026 15:04:41 +0000
Message-ID: <501042.c4083266047@nixpkgs.nixlore.dev>
In-Reply-To: <501042@nixpkgs.nixlore.dev>
References: <501042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501042#issuecomment-4083266047
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501042 --package jenkins --additional-package nixosTests.jenkins`
Commit: `e411c49cbf42be06b4bd0acc289b1a2b3fddebbf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.jenkins

  :white_check_mark: 1 package built:

- jenkins

---

Error logs: `x86_64-linux`

nixosTests.jenkins
<pre>master # Vary: Accept-Encoding
master # X-CLI-Error: Jenkins URL is not configured (set Jenkins URL in the configuration)
master # X-Content-Type-Options: nosniff
master: output:
!!! Test &quot;jobs are declarative&quot; failed with error: &quot;command `/nix/store/rxbbl1x5pl187r35jglzami67j18bl92-jenkins-2.541.3/bin/jenkins-cli -s http://localhost:8080 -auth admin:$(cat /var/lib/jenkins/secrets/initialAdminPassword) list-jobs` failed (exit code 15)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     out = master.succeed(&quot;/nix/store/rxbbl1x5pl187r35jglzami67j18bl92-jenkins-2.541.3/bin/jenkins-cli -s http://localhost:8080 -auth admin:$(cat /var/lib/jenkins/secrets/initialAdminPassword) list-jobs&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/rxbbl1x5pl187r35jglzami67j18bl92-jenkins-2.541.3/bin/jenkins-cli -s http://localhost:8080 -auth admin:$(cat /var/lib/jenkins/secrets/initialAdminPassword) list-jobs` failed (exit code 15)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 33)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>
