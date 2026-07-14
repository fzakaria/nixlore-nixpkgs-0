From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.instrument-control: Build from source and 0.10.0 -> 0.10.1
Date: Tue, 14 Jul 2026 08:09:13 +0000
Message-ID: <528634.c4966780769@nixpkgs.nixlore.dev>
In-Reply-To: <528634@nixpkgs.nixlore.dev>
References: <528634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528634#issuecomment-4966780769
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528634 --additional-package octavePackages.instrument-control.tests`
Commit: `3cab26b4d7e765311f1fd79e2e02e0a80bdfe3cf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- octavePackages.instrument-control.tests.testOctavePkgTests

  :white_check_mark: 3 packages built:

- octavePackages.arduino
- octavePackages.instrument-control
- octavePackages.instrument-control.tests.testOctaveBuildEnv

---

Error logs: `x86_64-linux`

octavePackages.instrument-control.tests.testOctavePkgTests
<pre>Summary:

  PASS                              158
  FAIL                                9
  XFAIL (expected failure)           21

See the file /build/fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
/build/fntests.log
Please help improve Octave by contributing fixes for them.

130 (of 145) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /build/fntests.log).

error: ignoring const execution_exception&amp; while preparing to exit
Test failures detected in output.</pre>
