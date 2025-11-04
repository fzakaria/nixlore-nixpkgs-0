From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [25.05] immich: 2.0.1 -> 2.2.2
Date: Tue, 04 Nov 2025 19:06:32 +0000
Message-ID: <457807.c3487620074@nixpkgs.nixlore.dev>
In-Reply-To: <457807@nixpkgs.nixlore.dev>
References: <457807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457807#issuecomment-3487620074
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457807 -p immich -p nixosTests.immich`
Commit: [`2a191118453dc907deb810fc39679d3f8f61f76c`](https://github.com/NixOS/nixpkgs/commit/2a191118453dc907deb810fc39679d3f8f61f76c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a191118453dc907deb810fc39679d3f8f61f76c..pull/457807/head))
Merge: [`5cf74c9eae5d39a46c3cc0dd1e8687d27d5a6eeb`](https://github.com/NixOS/nixpkgs/commit/5cf74c9eae5d39a46c3cc0dd1e8687d27d5a6eeb)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/19079205848

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.immich

  :white_check_mark: 1 package built:

- immich

---

Error logs: `x86_64-linux`

nixosTests.immich
<pre>machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 33, in &lt;module&gt;
!!!     machine.wait_until_succeeds(&quot;ls /var/lib/immich/backups/*.sql.gz&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/jd20rkmqmkfkcvk2wl2lmzz7acq4svlr-python3-3.12.12/bin/python3.12)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
