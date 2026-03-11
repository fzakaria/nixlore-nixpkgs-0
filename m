From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcpad: init at version 7.6.2
Date: Wed, 11 Mar 2026 00:19:14 +0000
Message-ID: <498674.c4035324273@nixpkgs.nixlore.dev>
In-Reply-To: <498674@nixpkgs.nixlore.dev>
References: <498674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498674#issuecomment-4035324273
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498674`
Commit: [`be70aa826b99dd167edc7358115d758f009ec8c4`](https://github.com/NixOS/nixpkgs/commit/be70aa826b99dd167edc7358115d758f009ec8c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be70aa826b99dd167edc7358115d758f009ec8c4..pull/498674/head))
Merge: [`31e29cd7d97c8f8c68e53c3e6e8d12c28842daaa`](https://github.com/NixOS/nixpkgs/commit/31e29cd7d97c8f8c68e53c3e6e8d12c28842daaa)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/22930264700

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- calcpad

---
### `aarch64-linux`

  :x: 1 package failed to build:

- calcpad

---

Error logs: `aarch64-linux`

calcpad
<pre>  Passed Calcpad.Tests.HPUpperTriangularMatrixComparison.HPUpperTriangularMatrixOrderRows [14 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixCondE [391 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixAcsc [24 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixTransp [35 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixCondI [348 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixLu [32 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixAtan [30 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixScalarModulo [39 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixAtanh [18 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixMnormi [6 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixSvd [690 ms]
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixRSortRows [18 ms]
[xUnit.net 00:02:42.68]   Finished:    Calcpad.Tests
  Passed Calcpad.Tests.HPMatrixComparison.HPMatrixMnorm2 [670 ms]

Test Run Failed.
Total tests: 4068
     Passed: 4063
     Failed: 5
 Total time: 2.7248 Minutes</pre>
