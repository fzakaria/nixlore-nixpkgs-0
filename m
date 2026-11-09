From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-scan: 6.3.0 -> 6.3.1
Date: Mon, 09 Nov 2026 14:48:05 +0000
Message-ID: <585383.c6742980555@nixpkgs.nixlore.dev>
In-Reply-To: <585383@nixpkgs.nixlore.dev>
References: <585383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585383#issuecomment-6742980555
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585383`
Commit: `c784c9d6ec17f40cc95c8994dcd210d8b7d40e21`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- dep-scan
- python314Packages.ds-server-lib
- python313Packages.ds-server-lib

  ✅ 6 packages built:

- python313Packages.ds-reporting-lib
- python313Packages.ds-xbom-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-reporting-lib
- python314Packages.ds-xbom-lib
- python313Packages.ds-analysis-lib

---

python314Packages.ds-server-lib
<pre>collected 122 items

tests/test_simple.py ..............................F...........................................................................................

=================================== FAILURES ===================================
______________ test_validate_remote_url_accepts_plain_public_url _______________

    def test_validate_remote_url_accepts_plain_public_url():
        is_valid, message = simple_module._validate_remote_url(
            &quot;https://github.com/owasp-dep-scan/dep-scan.git&quot;,
            simple_module.allowed_git_schemes,
            False,
        )
&gt;       assert is_valid
E       assert False

tests/test_simple.py:589: AssertionError
=========================== short test summary info ============================
FAILED tests/test_simple.py::test_validate_remote_url_accepts_plain_public_url - assert False
======================== 1 failed, 121 passed in 0.45s =========================</pre>

python313Packages.ds-server-lib
<pre>collected 122 items

tests/test_simple.py ..............................F...........................................................................................

=================================== FAILURES ===================================
______________ test_validate_remote_url_accepts_plain_public_url _______________

    def test_validate_remote_url_accepts_plain_public_url():
        is_valid, message = simple_module._validate_remote_url(
            &quot;https://github.com/owasp-dep-scan/dep-scan.git&quot;,
            simple_module.allowed_git_schemes,
            False,
        )
&gt;       assert is_valid
E       assert False

tests/test_simple.py:589: AssertionError
=========================== short test summary info ============================
FAILED tests/test_simple.py::test_validate_remote_url_accepts_plain_public_url - assert False
======================== 1 failed, 121 passed in 1.02s =========================</pre>
