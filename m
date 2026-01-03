From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.beancount: fix failing tests
Date: Sat, 03 Jan 2026 15:09:42 +0000
Message-ID: <476614.c3707120131@nixpkgs.nixlore.dev>
In-Reply-To: <476614@nixpkgs.nixlore.dev>
References: <476614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476614#issuecomment-3707120131
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476614`
Commit: `34689960ac7bb2139fc308fb16eb7ead9f3f92ed`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

  :white_check_mark: 39 packages built:

- beancount (python313Packages.beancount)
- beancount-ing-diba
- beancount-ing-diba.dist
- beancount-share
- beancount-share.dist
- beancount.dist (python313Packages.beancount.dist)
- beanprice
- beanprice.dist
- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- ledger2beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-periodic
- python313Packages.beancount-periodic.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.beancount
- python314Packages.beancount-docverif
- python314Packages.beancount-docverif.dist
- python314Packages.beancount-periodic
- python314Packages.beancount-periodic.dist
- python314Packages.beancount-plugin-utils
- python314Packages.beancount-plugin-utils.dist
- python314Packages.beancount.dist
- python314Packages.beangulp
- python314Packages.beangulp.dist
- python314Packages.beanquery
- python314Packages.beanquery.dist

---

Error logs: `aarch64-darwin`

python314Packages.fava
<pre>        expected: str | None,
    ) -&gt; None:
        start_date = fromisoformat(date_input)
        if expected is None:
&gt;           with pytest.raises(ValueError, match=&quot;day is out of range&quot;):
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           AssertionError: Regex pattern did not match.
E            Regex: &#x27;day is out of range&#x27;
E            Input: &#x27;day 30 must be in range 1..28 for month 2 in year 2018&#x27;

tests/test_util_date.py:389: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/var/nix/builds/nix-45494-3023237044/fava-frontend-1.30.7/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_util_date.py::test_month_offset[2018-01-30-1-None] - AssertionError: Regex pattern did not match.
============= 1 failed, 450 passed, 2 skipped, 1 warning in 2.95s ==============</pre>
