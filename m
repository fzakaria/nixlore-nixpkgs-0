From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 06:56:32 +0000
Message-ID: <567242.c5905871832@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5905871832
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`265a4f8a14dce47338224dd997d8060c3e041799`](https://github.com/NixOS/nixpkgs/commit/265a4f8a14dce47338224dd997d8060c3e041799) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/265a4f8a14dce47338224dd997d8060c3e041799..pull/567242/head))
Merge: [`699cb1bd1a2ea18e2a49c423c1941c3ae47901a8`](https://github.com/NixOS/nixpkgs/commit/699cb1bd1a2ea18e2a49c423c1941c3ae47901a8)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36678437514

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/bac07gb0h1d1lbx09qgw5zibs13mii47-paperclip-0.3.1-unstable-2026-09-30
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>controller # curl: (7) Failed to connect to controller:3115 after 4 ms: Could not connect to server
controller # curl: (7) Failed to connect to controller:3115 after 7 ms: Could not connect to server
controller # curl: (7) Failed to connect to controller:3115 after 5 ms: Could not connect to server
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 10, in &lt;module&gt;
!!!     controller.wait_until_succeeds(&quot;curl -fsS http://controller:3115/api/health | jq -e &#x27;.status == \&quot;ok\&quot;&#x27;&quot;, timeout=180)
!!!
!!! RequestedAssertionFailed: action timed out after 180.15 seconds (timeout=180.0)
cleanup
kill QemuMachine (pid 90)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T06:53:41Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.34 seconds)</pre>
