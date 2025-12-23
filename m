From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python313Packages.pysigma: 0.11.23 -> 1.0.2
Date: Tue, 23 Dec 2025 08:50:09 +0000
Message-ID: <473396.c3685776187@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396#issuecomment-3685776187
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473396`
Commit: `a0deafea674bd0af6b5e706fbd68153d3f9fc9ed`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python312Packages.pysigma-backend-insightidr
- python312Packages.pysigma-backend-insightidr.dist
- python312Packages.pysigma-backend-sqlite
- python312Packages.pysigma-backend-sqlite.dist
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-insightidr.dist
- python313Packages.pysigma-backend-sqlite
- python313Packages.pysigma-backend-sqlite.dist
- sigma-cli
- sigma-cli.dist

  :white_check_mark: 40 packages built:

- python312Packages.diskcache-stubs
- python312Packages.diskcache-stubs.dist
- python312Packages.pysigma
- python312Packages.pysigma-backend-elasticsearch
- python312Packages.pysigma-backend-elasticsearch.dist
- python312Packages.pysigma-backend-loki
- python312Packages.pysigma-backend-loki.dist
- python312Packages.pysigma-backend-opensearch
- python312Packages.pysigma-backend-opensearch.dist
- python312Packages.pysigma-backend-qradar
- python312Packages.pysigma-backend-qradar.dist
- python312Packages.pysigma-backend-splunk
- python312Packages.pysigma-backend-splunk.dist
- python312Packages.pysigma-pipeline-crowdstrike
- python312Packages.pysigma-pipeline-crowdstrike.dist
- python312Packages.pysigma-pipeline-sysmon
- python312Packages.pysigma-pipeline-sysmon.dist
- python312Packages.pysigma-pipeline-windows
- python312Packages.pysigma-pipeline-windows.dist
- python312Packages.pysigma.dist
- python313Packages.diskcache-stubs
- python313Packages.diskcache-stubs.dist
- python313Packages.pysigma
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-elasticsearch.dist
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-loki.dist
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-opensearch.dist
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-qradar.dist
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-backend-splunk.dist
- python313Packages.pysigma-pipeline-crowdstrike
- python313Packages.pysigma-pipeline-crowdstrike.dist
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-sysmon.dist
- python313Packages.pysigma-pipeline-windows
- python313Packages.pysigma-pipeline-windows.dist
- python313Packages.pysigma.dist

---

Error logs: `x86_64-linux`

python312Packages.pysigma-backend-insightidr
<pre>FAILED tests/test_backend_insight_idr.py::test_insight_idr_value_eq_or_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_keyword_or_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_keyword_and_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_value_eq_and_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_contains_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_contains_all_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_startswith_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_endswith_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_re_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_cidr_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_base64_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_condition_nested_logic - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_not_1_of_filter_condition - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_multi_selection_same_field - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_simple - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_process_creation_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_dns_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_web_proxy_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_unsupported_aggregate_conditions_rule_type - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
========================= 29 failed, 4 passed in 2.24s =========================</pre>

python312Packages.pysigma-backend-sqlite
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pysigma_backend_sqlite-0.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pysigma_backend_sqlite-0.2.0-py3-none-any.whl
  - pysigma&lt;0.12.0,&gt;=0.11.17 not satisfied by version 1.0.2</pre>

python313Packages.pysigma-backend-insightidr
<pre>FAILED tests/test_backend_insight_idr.py::test_insight_idr_value_eq_or_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_keyword_or_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_keyword_and_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_value_eq_and_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_contains_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_contains_all_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_startswith_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_endswith_any_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_re_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_cidr_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_base64_query - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_condition_nested_logic - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_not_1_of_filter_condition - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_backend_insight_idr.py::test_insight_idr_multi_selection_same_field - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_simple - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_process_creation_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_dns_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_web_proxy_field_mapping - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
FAILED tests/test_insight_idr_pipeline.py::test_insight_idr_pipeline_unsupported_aggregate_conditions_rule_type - TypeError: AggregateRuleProcessingCondition.match() missing 1 required posi...
========================= 29 failed, 4 passed in 2.72s =========================</pre>
