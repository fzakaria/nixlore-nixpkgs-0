From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeon: 1.1.0 -> 1.3.0
Date: Sun, 21 Sep 2025 14:50:32 +0000
Message-ID: <444856.c3316043640@nixpkgs.nixlore.dev>
In-Reply-To: <444856@nixpkgs.nixlore.dev>
References: <444856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444856#issuecomment-3316043640
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444856`
Commit: [`91329622e46caea897e0415dcd0899075013a95b`](https://github.com/NixOS/nixpkgs/commit/91329622e46caea897e0415dcd0899075013a95b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91329622e46caea897e0415dcd0899075013a95b..pull/444856/head))
Merge: [`60a3b29ed1af96a0da35d545e372bb730b56b775`](https://github.com/NixOS/nixpkgs/commit/60a3b29ed1af96a0da35d545e372bb730b56b775)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17894634034

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- opencloud
- pigeon
- verifpal

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- opencloud
- pigeon
- verifpal

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- opencloud

  :white_check_mark: 2 packages built:

- pigeon
- verifpal

---

Error logs: `x86_64-darwin`

opencloud
<pre>
  [FAILED] Failed after 0.113s.
  Expected
      &lt;int&gt;: 2
  to equal
      &lt;int&gt;: 1
  In [It] at: /nix/build/nix-build-opencloud-3.4.0.drv-7539-567806547/source/services/search/pkg/search/debouncer_test.go:115 @ 09/21/25 14:50:01.713
------------------------------
•••

Summarizing 1 Failure:
  [FAIL] SpaceDebouncer [It] fires at the timeout even when continuously debounced
  /nix/build/nix-build-opencloud-3.4.0.drv-7539-567806547/source/services/search/pkg/search/debouncer_test.go:115

Ran 35 of 35 Specs in 1.701 seconds
FAIL! -- 34 Passed | 1 Failed | 0 Pending | 0 Skipped
--- FAIL: TestSearch (1.71s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/search/pkg/search	3.482s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- opencloud
- pigeon
- verifpal
