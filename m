From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] beancount: 3.2.0 -> 3.2.3, fava: 1.30.12 -> 1.30.13
Date: Sat, 23 May 2026 03:55:43 +0000
Message-ID: <523226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523226
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag: https://github.com/beancount/beancount/releases/tag/3.2.3
Diff: https://github.com/beancount/beancount/compare/3.2.0...3.2.3

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Broken changes are solely from `fava` (and related packages) and will be addressed in #523227.

## `nixpkgs-review` result for [#523226](https://github.com/NixOS/nixpkgs/pull/523226)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523226`
Commit: [`88e9b2dfd225e25c25768635baedb8cfaa553b31`](https://github.com/NixOS/nixpkgs/commit/88e9b2dfd225e25c25768635baedb8cfaa553b31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88e9b2dfd225e25c25768635baedb8cfaa553b31..pull/523226/head))
Merge: [`e4dffecf43e9091aa54b9771bda6fcede7f4878a`](https://github.com/NixOS/nixpkgs/commit/e4dffecf43e9091aa54b9771bda6fcede7f4878a)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/26322826191

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

  :white_check_mark: 31 packages built:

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
- ledger2beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-periodic
- python313Packages.beancount-periodic.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist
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

Error logs: `x86_64-linux`

fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /build/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 457 passed, 2 skipped, 1 warning in 6.84s ==============</pre>

python314Packages.fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /build/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 457 passed, 2 skipped, 1 warning in 6.39s ==============</pre>

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

  :white_check_mark: 31 packages built:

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
- ledger2beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-periodic
- python313Packages.beancount-periodic.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist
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

Error logs: `aarch64-linux`

fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /build/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 457 passed, 2 skipped, 1 warning in 5.00s ==============</pre>

python314Packages.fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /build/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 457 passed, 2 skipped, 1 warning in 4.99s ==============</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

  :white_check_mark: 31 packages built:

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
- ledger2beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-periodic
- python313Packages.beancount-periodic.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist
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

Error logs: `x86_64-darwin`

fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-31529-2386382371/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 452 passed, 2 skipped, 1 warning in 7.73s ==============</pre>

python314Packages.fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-31529-2386382373/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 452 passed, 2 skipped, 1 warning in 6.06s ==============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

  :white_check_mark: 31 packages built:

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
- ledger2beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-periodic
- python313Packages.beancount-periodic.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist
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

fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-6294-3424500907/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 452 passed, 2 skipped, 1 warning in 4.41s ==============</pre>

python314Packages.fava
<pre>            )
E           AssertionError: Snaphot test failed. Snapshots can be updated with `pytest --snapshot-update`
E           assert {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}} == {&#x27;beancount_o...&#x27;: &#x27;()&#x27;, ...}}
E
E             Omitting 1 identical items, use -vv to show
E             Differing items:
E             {&#x27;beancount_options&#x27;: {&#x27;account_current_conversions&#x27;: &#x27;Conversions:Current&#x27;, &#x27;account_current_earnings&#x27;: &#x27;Earnings:Current&#x27;, &#x27;account_previous_balances&#x27;: &#x27;Opening-Balances&#x27;, [3...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/conftest.py:128: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-6294-3424500909/fava-frontend-1.30.12/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_json_api.py::test_api[options-/long-example/api/options] - AssertionError: Snaphot test failed. Snapshots can be updated with `pytest ...
============= 1 failed, 452 passed, 2 skipped, 1 warning in 3.22s ==============</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523226
base-commit: c6d13b99a225433160a8ba99766a25f0a2b876f8
