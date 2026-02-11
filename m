From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Wed, 11 Feb 2026 18:35:09 +0000
Message-ID: <478061.c3886213249@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-3886213249
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478061`
Commit: [`7288285b089d9b576fca2dd37c048f0f6bfc6c4d`](https://github.com/NixOS/nixpkgs/commit/7288285b089d9b576fca2dd37c048f0f6bfc6c4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7288285b089d9b576fca2dd37c048f0f6bfc6c4d..pull/478061/head))
Merge: [`98962dfd6c952a11cbab6146dbe2583b7bbafcc2`](https://github.com/NixOS/nixpkgs/commit/98962dfd6c952a11cbab6146dbe2583b7bbafcc2)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21913840602

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- xyce-parallel
- xyce-parallel.doc

  :white_check_mark: 2 packages built:

- xyce
- xyce.doc

---

Error logs: `aarch64-linux`

xyce-parallel
<pre> 1164 |     make_pair(_T1&amp;&amp; __x, _T2&amp;&amp; __y)
      |     ^~~~~~~~~
[ 98%] Built target DeviceInterfaceTest
[ 98%] Building CXX object src/test/GenExtTestHarnesses/CMakeFiles/TestIssue29.dir/TestIssue29.C.o
[100%] Linking CXX executable TestGH19
[100%] Linking CXX executable ADC_DACRunTest
[100%] Linking CXX executable testGenCoup
[100%] Linking CXX executable TestIssue29
[100%] Built target TestGH19
[100%] Building CXX object src/test/TwoLevelNewton/CMakeFiles/twoLevelNewtonLinearTran.dir/twoLevelNewtonLinearTran.C.o
[100%] Built target ADC_DACRunTest
[100%] Built target testGenCoup
[100%] Built target TestIssue29
[100%] Linking CXX executable twoLevelNewtonLinearTran
[100%] Built target twoLevelNewtonLinearTran
buildPhase completed in 20 minutes 2 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Testing output is in /build/Xyce/build/Xyce_Test/Netlists/
ERROR: no valid Xyce executable found</pre>
