From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Sat, 22 Nov 2025 01:58:35 +0000
Message-ID: <463656.c3565292562@nixpkgs.nixlore.dev>
In-Reply-To: <463656@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#issuecomment-3565292562
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463656 -p sylkserver -p nixosTests.sylkserver`
Commit: [`30f486da86e70351d5b26580276e6ad3f4ec9e19`](https://github.com/NixOS/nixpkgs/commit/30f486da86e70351d5b26580276e6ad3f4ec9e19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30f486da86e70351d5b26580276e6ad3f4ec9e19..pull/463656/head))
Merge: [`01a0674f96565308eb6112e9ee097648d9c08700`](https://github.com/NixOS/nixpkgs/commit/01a0674f96565308eb6112e9ee097648d9c08700)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/19588338113

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sylkserver

  :white_check_mark: 2 packages built:

- sylkserver
- sylkserver.dist (sylkserver.dist.dist)

---

Error logs: `x86_64-linux`

nixosTests.sylkserver
<pre>machine # [   20.696477] sylk-server[822]: INFO     [sylk.core]     TLS identity: C=NL,ST=Noord-Holland,L=Haarlem,O=AG Projects,OU=Sylkserver,CN=Sylkserver,EMAIL=devel@ag-projects.com
machine # [   20.761713] sylk-server[822]: INFO     [sylk.core]     TraceLogManager started in /var/log/sylkserver
machine # Connection to localhost (127.0.0.1) 5060 port [tcp/sip] succeeded!
machine: (finished: waiting for TCP port 5060 on localhost, in 8.99 seconds)
machine: must succeed: curl -f http://192.168.1.1:10888
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
machine # curl: (7) Failed to connect to 192.168.1.1 port 10888 after 56 ms: Could not connect to server
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;curl -f http://192.168.1.1:10888&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -f http://192.168.1.1:10888` failed (exit code 7)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sylkserver

  :white_check_mark: 2 packages built:

- sylkserver
- sylkserver.dist (sylkserver.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.sylkserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.sylkserver
