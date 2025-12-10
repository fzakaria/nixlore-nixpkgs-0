From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 10 Dec 2025 22:48:39 +0000
Message-ID: <452102.c3639267454@nixpkgs.nixlore.dev>
In-Reply-To: <452102@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#issuecomment-3639267454
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452102 --package-regex=python3[0-9]+Packages[.]atopile --package-regex=python3[0-9]+Packages[.]dbt-snowflake --package-regex=python3[0-9]+Packages[.]hydra-joblib-launcher --package-regex=python3[0-9]+Packages[.]langchain-experimental --package-regex=python3[0-9]+Packages[.]langchain-google-genai --package-regex=python3[0-9]+Packages[.]mpl-typst --package-regex=python3[0-9]+Packages[.]outlines --package-regex=python3[0-9]+Packages[.]pgspecial --package-regex=python3[0-9]+Packages[.]pomegranate --package-regex=python3[0-9]+Packages[.]pyoprf --package-regex=python3[0-9]+Packages[.]scikit-image --package-regex=python3[0-9]+Packages[.]txtai`
Commit: [`e9b6d5931c55217a281143271738768bd52be3cf`](https://github.com/NixOS/nixpkgs/commit/e9b6d5931c55217a281143271738768bd52be3cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9b6d5931c55217a281143271738768bd52be3cf..pull/452102/head))
Merge: [`5710947b4f8249f0bea9dfca84bb98f4f9789dd9`](https://github.com/NixOS/nixpkgs/commit/5710947b4f8249f0bea9dfca84bb98f4f9789dd9)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20113917298

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.atopile
- python313Packages.atopile.dist

  :white_check_mark: 44 packages built:

- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.hydra-joblib-launcher
- python312Packages.hydra-joblib-launcher.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.hydra-joblib-launcher
- python313Packages.hydra-joblib-launcher.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---

Error logs: `x86_64-linux`

python313Packages.atopile
<pre>..............................................................s.s.....s. [ 46%]
.......ssss..s.....................s.s...s..s.s.................s..ss... [ 51%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 67%]
.........................................................xxxxx.......... [ 72%]
.......................................ss............................... [ 77%]
.........................................x.....s........................ [ 82%]
........................................................................ [ 87%]
........................................................................ [ 93%]
.................................error uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fffbeb1b4d0&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
error uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fffbe647c50&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
error uploading: HTTPSConnectionPool(host=&#x27;telemetry.atopileapi.com&#x27;, port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError(&quot;&lt;urllib3.connection.HTTPSConnection object at 0x7fffbe9c0050&gt;: Failed to resolve &#x27;telemetry.atopileapi.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
....................................... [ 98%]
....................xxx..                                                [100%]
=================================== FAILURES ===================================
/nix/store/lcp5h087xp01smj5xjwddpnddq1lsw4d-python3.13-atopile-0.12.4/lib/python3.13/site-packages/faebryk/core/pathfinder.py:41: Failed: Timeout (&gt;10.0s) from pytest-timeout.
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_regression_rp2040_usb_diffpair - Failed: Timeout (&gt;10.0s) from pytest-timeout.
====== 1 failed, 1345 passed, 26 skipped, 21 xfailed in 79.45s (0:01:19) =======</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 40 packages built:

- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.hydra-joblib-launcher
- python312Packages.hydra-joblib-launcher.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.hydra-joblib-launcher
- python313Packages.hydra-joblib-launcher.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 36 packages built:

- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.hydra-joblib-launcher
- python312Packages.hydra-joblib-launcher.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.hydra-joblib-launcher
- python313Packages.hydra-joblib-launcher.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 40 packages built:

- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.hydra-joblib-launcher
- python312Packages.hydra-joblib-launcher.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.hydra-joblib-launcher
- python313Packages.hydra-joblib-launcher.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
