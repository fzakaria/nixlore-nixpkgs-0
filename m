From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 14:13:49 +0000
Message-ID: <466847.c3612465241@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#issuecomment-3612465241
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466847`
Commit: [`d542a8b0e4ba0f9c4ffbd914ff8cccb0f566babf`](https://github.com/NixOS/nixpkgs/commit/d542a8b0e4ba0f9c4ffbd914ff8cccb0f566babf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d542a8b0e4ba0f9c4ffbd914ff8cccb0f566babf..pull/466847/head))
Merge: [`44cc0f0f6d53adb9e84f83b95d6bf55b396296f1`](https://github.com/NixOS/nixpkgs/commit/44cc0f0f6d53adb9e84f83b95d6bf55b396296f1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19930011676

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- gnocchiclient (python313Packages.python-gnocchiclient)
- gnocchiclient.dist (python313Packages.python-gnocchiclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python312Packages.python-gnocchiclient
- python312Packages.python-gnocchiclient.dist

  :white_check_mark: 4 packages built:

- python312Packages.futurist
- python312Packages.futurist.dist
- python313Packages.futurist
- python313Packages.futurist.dist

---

Error logs: `x86_64-linux`

gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 3.06s ====================</pre>

python312Packages.python-gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 3.73s ====================</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- gnocchiclient (python313Packages.python-gnocchiclient)
- gnocchiclient.dist (python313Packages.python-gnocchiclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python312Packages.python-gnocchiclient
- python312Packages.python-gnocchiclient.dist

  :white_check_mark: 4 packages built:

- python312Packages.futurist
- python312Packages.futurist.dist
- python313Packages.futurist
- python313Packages.futurist.dist

---

Error logs: `aarch64-linux`

gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_measures_exhautic_format - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 1.59s ====================</pre>

python312Packages.python-gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 1.71s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- gnocchiclient (python313Packages.python-gnocchiclient)
- gnocchiclient.dist (python313Packages.python-gnocchiclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python312Packages.python-gnocchiclient
- python312Packages.python-gnocchiclient.dist

  :white_check_mark: 4 packages built:

- python312Packages.futurist
- python312Packages.futurist.dist
- python313Packages.futurist
- python313Packages.futurist.dist

---

Error logs: `x86_64-darwin`

gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_osc.py::OpenstackClentPluginTest::test_osc_client - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 2.83s ====================</pre>

python312Packages.python-gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 2.95s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- gnocchiclient (python313Packages.python-gnocchiclient)
- gnocchiclient.dist (python313Packages.python-gnocchiclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python312Packages.python-gnocchiclient
- python312Packages.python-gnocchiclient.dist

  :white_check_mark: 4 packages built:

- python312Packages.futurist
- python312Packages.futurist.dist
- python313Packages.futurist
- python313Packages.futurist.dist

---

Error logs: `aarch64-darwin`

gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_osc.py::OpenstackClentPluginTest::test_osc_client - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 1.37s ====================</pre>

python312Packages.python-gnocchiclient
<pre>FAILED build/lib/gnocchiclient/tests/functional/test_metric.py::MetricClientTest::test_metric_listing - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_status_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_others.py::MetricClientTest::test_build_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_resource_type_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource_type.py::ResourceTypeClientTest::test_help - TypeError: expected str, bytes or os.PathLike object, not NoneType
FAILED build/lib/gnocchiclient/tests/functional/test_resource.py::ResourceClientTest::test_resource_scenario - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR gnocchiclient/tests/functional/test_aggregates.py
ERROR gnocchiclient/tests/functional/test_archive_policy.py
ERROR gnocchiclient/tests/functional/test_archive_policy_rule.py
ERROR gnocchiclient/tests/functional/test_benchmark.py
ERROR gnocchiclient/tests/functional/test_capabilities.py
ERROR gnocchiclient/tests/functional/test_metric.py
ERROR gnocchiclient/tests/functional/test_osc.py
ERROR gnocchiclient/tests/functional/test_others.py
ERROR gnocchiclient/tests/functional/test_resource.py
ERROR gnocchiclient/tests/functional/test_resource_type.py
ERROR gnocchiclient/tests/unit/test_auth.py
ERROR gnocchiclient/tests/unit/test_exceptions.py
=================== 22 failed, 6 passed, 12 errors in 1.89s ====================</pre>
