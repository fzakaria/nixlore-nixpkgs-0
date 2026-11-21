From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.9.1 -> 2.9.2
Date: Sat, 21 Nov 2026 09:45:28 +0000
Message-ID: <591186.c7060787066@nixpkgs.nixlore.dev>
In-Reply-To: <591186@nixpkgs.nixlore.dev>
References: <591186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591186#issuecomment-7060787066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591186 --package python3Packages.dnspython`
Commit: `9e62e9d9bcf0e08dd7d5d25accf083247b0de590`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python3Packages.dnspython

---

python3Packages.dnspython
<pre>tests/test_rdata.py:516:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
dns/rdata.py:903: in from_text
    with dns.exception.ExceptionWrapper(dns.exception.SyntaxError):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = &lt;dns.exception.ExceptionWrapper object at 0x7ffff458cc30&gt;
exc_type = &lt;class &#x27;OSError&#x27;&gt;, exc_val = OSError(&#x27;protocol not found&#x27;)
exc_tb = &lt;traceback object at 0x7ffff473ddc0&gt;

    def __exit__(self, exc_type, exc_val, exc_tb):
        if exc_type is not None and not isinstance(exc_val, self.exception_class):
&gt;           raise self.exception_class(str(exc_val)) from exc_val
E           dns.exception.SyntaxError: protocol not found

dns/exception.py:165: SyntaxError
=========================== short test summary info ============================
FAILED tests/test_rdata.py::RdataTestCase::test_wks_bounds - dns.exception.SyntaxError: protocol not found
========== 1 failed, 1475 passed, 243 skipped, 1 deselected in 3.39s ===========</pre>
