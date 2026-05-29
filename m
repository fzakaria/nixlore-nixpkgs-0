From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] poco: 1.15.2 -> 1.15.3
Date: Fri, 29 May 2026 22:03:14 +0000
Message-ID: <525709.c4580225311@nixpkgs.nixlore.dev>
In-Reply-To: <525709@nixpkgs.nixlore.dev>
References: <525709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525709#issuecomment-4580225311
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525709 -p poco`
Commit: [`5c40e92742e10325468680e1bf729190931e0af6`](https://github.com/NixOS/nixpkgs/commit/5c40e92742e10325468680e1bf729190931e0af6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c40e92742e10325468680e1bf729190931e0af6..pull/525709/head))
Merge: [`a5115e141403b4844d008a3022c5170735c2cb71`](https://github.com/NixOS/nixpkgs/commit/a5115e141403b4844d008a3022c5170735c2cb71)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26663029478

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- poco
- poco.dev (poco.dev.dev)

---

Error logs: `x86_64-darwin`

poco
<pre>HashMapTest::testIndex:

!!!FAILURES!!!
Runs: 951   Failures: 1   Errors: 0

There was 1 failure:
 1: CppUnit::TestCaller&lt;TaskManagerTest&gt;.testCancel
    &quot;to.progress() == 0.5&quot;
    in &quot;/nix/build/nix-47441-1571703629/source/Foundation/testsuite/src/TaskManagerTest.cpp&quot;, line 306

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 319.66 sec

The following tests FAILED:
	  1 - Foundation (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)
