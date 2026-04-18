From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: 2.54.0 -> 2.58.0
Date: Sat, 18 Apr 2026 09:23:53 +0000
Message-ID: <510437.c4273325167@nixpkgs.nixlore.dev>
In-Reply-To: <510437@nixpkgs.nixlore.dev>
References: <510437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510437#issuecomment-4273325167
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the build flaky?  Hydra says
```
=========================== short test summary info ============================
FAILED tests/test_sessions.py::test_aggregates_deprecated - sentry_init = <function sentry_init.<locals>.inner at 0x7fffece849a0>
========= 1 failed, 2111 passed, 114 skipped, 2188 warnings in 21.87s ==========
```
but the same-hashed derivation succeeds for me locally.  (it's a nixos-unstable blocker, BTW)
