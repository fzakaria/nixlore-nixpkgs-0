From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stellar-core: 26.1.0 -> 27.0.0, disable flaky PostgreSQL test
Date: Sun, 07 Jun 2026 04:43:12 +0000
Message-ID: <527392.c4641441370@nixpkgs.nixlore.dev>
In-Reply-To: <527392@nixpkgs.nixlore.dev>
References: <527392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527392#issuecomment-4641441370
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527392`
Commit: [`cb960045a04485141c5bf386c7c213d1d558ae1f`](https://github.com/NixOS/nixpkgs/commit/cb960045a04485141c5bf386c7c213d1d558ae1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb960045a04485141c5bf386c7c213d1d558ae1f..pull/527392/head))
Merge: [`9091b79b703b944d4ce40a4c773e8db72e580900`](https://github.com/NixOS/nixpkgs/commit/9091b79b703b944d4ce40a4c773e8db72e580900)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/27081537229

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stellar-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stellar-core

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stellar-core

---

stellar-core
<pre>
Randomness seeded to: 20611

-------------------------------------------------------------------------------
standalone
  protocol version 27
-------------------------------------------------------------------------------
test/test.cpp:459
...............................................................................

test/test.cpp:941: FAILED:
  {Unknown expression after the reported line}
due to unexpected exception with message:
  bind: Operation not permitted

&lt;done&gt;
===============================================================================
test cases: 1 | 1 failed
assertions: 3 | 2 passed | 1 failed
</pre>
