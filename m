From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadow: Patch comments and tests
Date: Sun, 09 Nov 2025 18:42:18 +0000
Message-ID: <458284.r3440247411@nixpkgs.nixlore.dev>
In-Reply-To: <458284@nixpkgs.nixlore.dev>
References: <458284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458284#pullrequestreview-3440247411
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built the test suite on both big linuxes:
```
shadow> PASS: test_atoi_strtoi
shadow> PASS: test_adds
shadow> PASS: test_chkname
shadow> PASS: test_snprintf
shadow> PASS: test_strncpy
shadow> PASS: test_strtcpy
shadow> PASS: test_typetraits
shadow> ============================================================================
shadow> Testsuite summary for shadow 4.18.0
shadow> ============================================================================
shadow> # TOTAL: 7
shadow> # PASS:  7
shadow> # SKIP:  0
shadow> # XFAIL: 0
shadow> # FAIL:  0
shadow> # XPASS: 0
shadow> # ERROR: 0
shadow> ============================================================================
```
I see no issues, thank you for doing this!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
