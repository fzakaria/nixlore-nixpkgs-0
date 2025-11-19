From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fetch patch fixing CVE-2025-12863 in xmlSetTreeDoc
Date: Wed, 19 Nov 2025 02:29:06 +0000
Message-ID: <463018.c3550387974@nixpkgs.nixlore.dev>
In-Reply-To: <463018@nixpkgs.nixlore.dev>
References: <463018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463018#issuecomment-3550387974
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
llvm> Failed Tests (1):
llvm>   LLVM :: tools/llvm-mt/big_merge.test
llvm>
llvm>
llvm> Testing Time: 77.22s
llvm>
llvm> Total Discovered Tests: 68742
llvm>   Skipped          :    21 (0.03%)
llvm>   Unsupported      :  2493 (3.63%)
llvm>   Passed           : 66035 (96.06%)
llvm>   Expectedly Failed:   192 (0.28%)
llvm>   Failed           :     1 (0.00%)
```
This test consistently fails when I cherry-pick this PR into master.
