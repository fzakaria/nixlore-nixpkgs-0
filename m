From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysmhi: 1.0.2 -> 1.1.0
Date: Mon, 20 Oct 2025 18:00:59 +0000
Message-ID: <453702.c3423178721@nixpkgs.nixlore.dev>
In-Reply-To: <453702@nixpkgs.nixlore.dev>
References: <453702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453702#issuecomment-3423178721
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453702`
Commit: [`921f8747bc33569976bca5d3858e0d1720270fa4`](https://github.com/NixOS/nixpkgs/commit/921f8747bc33569976bca5d3858e0d1720270fa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/921f8747bc33569976bca5d3858e0d1720270fa4..pull/453702/head))
Merge: [`7b5e72488b01a66d2b0facd79b315514c13bdd3b`](https://github.com/NixOS/nixpkgs/commit/7b5e72488b01a66d2b0facd79b315514c13bdd3b)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18659883948

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.smhi
- python312Packages.pysmhi
- python312Packages.pysmhi.dist
- python313Packages.pysmhi
- python313Packages.pysmhi.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.smhi
- python312Packages.pysmhi
- python312Packages.pysmhi.dist
- python313Packages.pysmhi
- python313Packages.pysmhi.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pysmhi
- python312Packages.pysmhi.dist
- python313Packages.pysmhi
- python313Packages.pysmhi.dist

---

Error logs: `x86_64-darwin`

python312Packages.pysmhi
<pre>/nix/store/02qchljsh8m099yrv143q79c4ynrwl3j-python3.12-aiohttp-3.12.15/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
2025-10-20 18:00:20.281 DEBUG    MainThread asyncio:selector_events.py:64 Using selector: KqueueSelector
=========================== short test summary info ============================
ERROR tests/test_smhi_fire_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_total_precipitation - PermissionError: [Errno 1] Operation not permitted
============================== 15 errors in 2.30s ==============================</pre>

python313Packages.pysmhi
<pre>/nix/store/ay15kagv927bzzmjdj6lxmn28by1ryxj-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
2025-10-20 18:00:20.124 DEBUG    MainThread asyncio:selector_events.py:64 Using selector: KqueueSelector
=========================== short test summary info ============================
ERROR tests/test_smhi_fire_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_total_precipitation - PermissionError: [Errno 1] Operation not permitted
============================== 15 errors in 2.12s ==============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pysmhi
- python312Packages.pysmhi.dist
- python313Packages.pysmhi
- python313Packages.pysmhi.dist

---

Error logs: `aarch64-darwin`

python312Packages.pysmhi
<pre>/nix/store/ygsfyannqsm4rcvi4kac9w7ssmvgqz6y-python3.12-aiohttp-3.12.15/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
2025-10-20 17:59:32.706 DEBUG    MainThread asyncio:selector_events.py:64 Using selector: KqueueSelector
=========================== short test summary info ============================
ERROR tests/test_smhi_fire_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_total_precipitation - PermissionError: [Errno 1] Operation not permitted
============================== 15 errors in 1.28s ==============================</pre>

python313Packages.pysmhi
<pre>/nix/store/h09cb0mcawwpxsja1r2z5h1bkf6g66b0-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
2025-10-20 17:59:32.630 DEBUG    MainThread asyncio:selector_events.py:64 Using selector: KqueueSelector
=========================== short test summary info ============================
ERROR tests/test_smhi_fire_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/daily/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;-url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/fwif1g/version/1/hourly/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_fire_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_ratelimiting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[500-Internal Server Error-500, message=&#x27;Internal Server Error&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[404-Not found-404, message=&#x27;Not found&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_api_failure[429-Too Many Requests-429, message=&#x27;Too Many Requests&#x27;, url=&#x27;https://opendata-download-metfcst.smhi.se/api/category/pmp3g/version/2/geotype/point/lon/16.15035/lat/58.570784/data.json&#x27;] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_malformed_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_six_digits_rounding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_smhi_forecast.py::test_total_precipitation - PermissionError: [Errno 1] Operation not permitted
============================== 15 errors in 1.22s ==============================</pre>
