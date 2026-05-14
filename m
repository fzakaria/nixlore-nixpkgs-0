From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 25.11] macaulay2: init at 1.26.05
Date: Thu, 14 May 2026 01:36:09 +0000
Message-ID: <519886.c4446615040@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4446615040
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519886  -p macaulay2.tests.core -p macaulay2.tests.all-packages`
Commit: [`78ef1b15cd50ad2456a6dcdea02c91b1e1c9f466`](https://github.com/NixOS/nixpkgs/commit/78ef1b15cd50ad2456a6dcdea02c91b1e1c9f466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78ef1b15cd50ad2456a6dcdea02c91b1e1c9f466..pull/519886/head))
Merge: [`be233df00019c8b09a05830115dacd6eb2366027`](https://github.com/NixOS/nixpkgs/commit/be233df00019c8b09a05830115dacd6eb2366027)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25833348561

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---
### `aarch64-linux`

  :x: 1 package failed to build:

- macaulay2.tests.all-packages

  :white_check_mark: 1 package built:

- macaulay2.tests.core

---

Error logs: `aarch64-linux`

macaulay2.tests.all-packages
<pre> -- capturing check(14, &quot;WittVectors&quot;)        -- .58608s elapsed
 -- capturing check(15, &quot;WittVectors&quot;)        -- .284075s elapsed
 -- capturing check(16, &quot;WittVectors&quot;)        -- .270944s elapsed
 -- capturing check(17, &quot;WittVectors&quot;)        -- .950049s elapsed
 -- capturing check(18, &quot;WittVectors&quot;)        -- 5.01704s elapsed
 -- capturing check(19, &quot;WittVectors&quot;)        -- .428489s elapsed
 -- capturing check(20, &quot;WittVectors&quot;)        -- .21815s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .418413s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.09068s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .784522s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 37.9501s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .739471s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 16.2923s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .224566s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .198025s elapsed

 -- package(s) with failing tests: DeterminantalRepresentations</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- macaulay2.tests.all-packages
- macaulay2.tests.core
