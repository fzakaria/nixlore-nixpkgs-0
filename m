From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] valkey: skip flaky test
Date: Tue, 12 May 2026 10:18:08 +0000
Message-ID: <519263.c4429509634@nixpkgs.nixlore.dev>
In-Reply-To: <519263@nixpkgs.nixlore.dev>
References: <519263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519263#issuecomment-4429509634
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519263 -p valkey`
Commit: [`527fdf2f25fcb1802722a734309418f55e032dc0`](https://github.com/NixOS/nixpkgs/commit/527fdf2f25fcb1802722a734309418f55e032dc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/527fdf2f25fcb1802722a734309418f55e032dc0..pull/519263/head))
Merge: [`ba843402b5265c397c018386fb243a66af0b52d9`](https://github.com/NixOS/nixpkgs/commit/ba843402b5265c397c018386fb243a66af0b52d9)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/25727329793

---
### `x86_64-linux`

  :x: 1 package failed to build:

- valkey

---

Error logs: `x86_64-linux`

valkey
<pre>  31 seconds - integration/replication-4
  49 seconds - integration/psync2
  31 seconds - integration/replication-buffer
  1 seconds - integration/skip-rdb-checksum
  1 seconds - integration/valkey-benchmark
  11 seconds - integration/shutdown
  11 seconds - integration/valkey-cli
  136 seconds - integration/replication
  242 seconds - integration/replication-psync
  0 seconds - bitops-large-memory
  0 seconds - violations
  0 seconds - list-large-memory
  0 seconds - set-large-memory
  40 seconds - cluster

!!! WARNING The following tests failed:

*** AOF rewrite during write load: RDB preamble=yes in tests/unit/aofrw.tcl
*** AOF rewrite during write load: RDB preamble=no in tests/unit/aofrw.tcl
Cleanup: may take some time... OK</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- valkey

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- valkey

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- valkey
