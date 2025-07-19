From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 14:20:18 +0000
Message-ID: <426649.c3092376457@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092376457
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds like a `pytest` bug. How about reporting it upstream?

I can't reproduce it upstream in the basic expression test suite:

https://github.com/pytest-dev/pytest/blob/5f993856350d1cff144e48810b1c0137c8ec45c5/testing/test_mark_expression.py#L24-L51

When I add `not (true) -> False` (and the inverse) there, they still pass...

So this must be going wrong somewhere else.
