From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atticd: add local PostgreSQL provisioning
Date: Fri, 25 Sep 2026 08:40:36 +0000
Message-ID: <542533.c5829503352@nixpkgs.nixlore.dev>
In-Reply-To: <542533@nixpkgs.nixlore.dev>
References: <542533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542533#issuecomment-5829503352
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542533 --additional-package nixosTests.atticd`
Commit: [`d517554f935027ac1f048201c98fc48635e85b05`](https://github.com/NixOS/nixpkgs/commit/d517554f935027ac1f048201c98fc48635e85b05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d517554f935027ac1f048201c98fc48635e85b05..pull/542533/head))
Merge: [`5d9c76a8ec3daee06cbb492bb1c9aa8cb6fea0dc`](https://github.com/NixOS/nixpkgs/commit/5d9c76a8ec3daee06cbb492bb1c9aa8cb6fea0dc)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113756132

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.atticd

---

Error logs: `x86_64-linux`

nixosTests.atticd
<pre>!!!     postgres.succeed(&quot;attic push test-cache /nix/store/1gwr84c34mx1ql8qwvwlq7jfjw507wr7-atticd-env&quot;)
!!!
!!! RequestedAssertionFailed: command `attic push test-cache /nix/store/1gwr84c34mx1ql8qwvwlq7jfjw507wr7-atticd-env` failed (exit code 1)
cleanup
kill QemuMachine (pid 47)
local # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
local # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
local # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
local # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 49)
postgres # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
postgres # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
postgres # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
postgres # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 50)
s3 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
s3 # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
s3 # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
s3 # [2026-09-25T08:40:09Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.36 seconds)</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.atticd
