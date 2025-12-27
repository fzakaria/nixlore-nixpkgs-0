From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] apple-sdk: drop `FamilyDisplayName`
Date: Sat, 27 Dec 2025 08:13:57 +0000
Message-ID: <472778.c3693822936@nixpkgs.nixlore.dev>
In-Reply-To: <472778@nixpkgs.nixlore.dev>
References: <472778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472778#issuecomment-3693822936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log file left behind by a (non-Hydra) build doesn't seem helpful:
```
================================================
   GNU grep 3.12: gnulib-tests/test-suite.log
================================================

# TOTAL: 315
# PASS:  277
# SKIP:  37
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

System information (uname -a): Darwin 25.0.0 Darwin Kernel Version 25.0.0: Wed Sep 17 21:38:03 PDT 2025; root:xnu-12377.1.9~141/RELEASE_ARM64_T8112 arm64 arm

.. contents:: :depth: 2

FAIL: test-nl_langinfo-mt
=========================

FAIL test-nl_langinfo-mt (exit status: 134)
```
