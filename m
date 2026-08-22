From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cramjam: fix hash
Date: Sat, 22 Aug 2026 20:59:25 +0000
Message-ID: <555410.c5382569633@nixpkgs.nixlore.dev>
In-Reply-To: <555410@nixpkgs.nixlore.dev>
References: <555410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555410#issuecomment-5382569633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555410`
Commit: `a9d7c5a803c3d29f411851593b7e7b58d644da7d`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.intake
- python313Packages.pulsar-client
- python314Packages.intake
- python314Packages.pulsar-client
- weblate

  :white_check_mark: 206 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- barman
- contact
- convertx
- crewai
- dvc
- dvc-with-remotes
- exegol
- froide
- froide-govplan
- gpt-cli
- hashcat
- inventree
- lacus
- lasuite-docs
- lasuite-drive
- lasuite-meet
- markitdown
- markitdown-mcp
- mediagoblin
- meshtastic
- newelle
- open-webui
- paperless-ngx
- parsedmarc
- phonemizer
- pretalx
- pretix
- python313Packages.acquire
- python313Packages.apache-beam
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.clu
- python313Packages.cohere
- python313Packages.confluent-kafka
- python313Packages.cramjam
- python313Packages.crewai
- python313Packages.csvw
- python313Packages.daft
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-target
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dm-sonnet
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.fastavro
- python313Packages.fastparquet
- python313Packages.flow-record
- python313Packages.flower
- python313Packages.flowlogs-reader
- python313Packages.frictionless
- python313Packages.hdfs
- python313Packages.intake-parquet
- python313Packages.kafka-python
- python313Packages.kokoro
- python313Packages.kombu
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.layoutparser
- python313Packages.lida
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-command-r
- python313Packages.llm-sentence-transformers
- python313Packages.llmx
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.misaki
- python313Packages.mlcroissant
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mplhep
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.parquet
- python313Packages.parsedmarc
- python313Packages.pdfplumber
- python313Packages.phonemizer
- python313Packages.pins
- python313Packages.pyiceberg
- python313Packages.pypasser
- python313Packages.pytest-celery
- python313Packages.python-snappy
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.speechrecognition
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.svgdigitizer
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.syne-tune
- python313Packages.tami4edgeapi
- python313Packages.tenant-schemas-celery
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python313Packages.unstructured-inference
- python313Packages.uproot
- python314Packages.apache-beam
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.cohere
- python314Packages.confluent-kafka
- python314Packages.cramjam
- python314Packages.crewai
- python314Packages.csvw
- python314Packages.daft
- python314Packages.dissect-cobaltstrike
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.fastavro
- python314Packages.fastparquet
- python314Packages.flow-record
- python314Packages.flower
- python314Packages.flowlogs-reader
- python314Packages.frictionless
- python314Packages.hdfs
- python314Packages.intake-parquet
- python314Packages.kafka-python
- python314Packages.kokoro
- python314Packages.kombu
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.layoutparser
- python314Packages.lida
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-command-r
- python314Packages.llm-sentence-transformers
- python314Packages.llmx
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.misaki
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mplhep
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.parquet
- python314Packages.parsedmarc
- python314Packages.pdfplumber
- python314Packages.phonemizer
- python314Packages.pins
- python314Packages.pyiceberg
- python314Packages.pypasser
- python314Packages.pytest-celery
- python314Packages.python-snappy
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.speechrecognition
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.svgdigitizer
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tami4edgeapi
- python314Packages.tenant-schemas-celery
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.uproot
- swh
- tests.home-assistant-components.tami4
- tocpdf
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- wifite2

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.intake
- python313Packages.pulsar-client
- python314Packages.intake
- python314Packages.pulsar-client

  :white_check_mark: 199 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- barman
- contact
- convertx
- crewai
- dvc
- dvc-with-remotes
- exegol
- froide
- froide-govplan
- gpt-cli
- hashcat
- inventree
- lacus
- lasuite-docs
- lasuite-drive
- lasuite-meet
- markitdown
- markitdown-mcp
- mediagoblin
- meshtastic
- newelle
- open-webui
- paperless-ngx
- parsedmarc
- phonemizer
- pretalx
- pretix
- python313Packages.acquire
- python313Packages.apache-beam
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.cohere
- python313Packages.confluent-kafka
- python313Packages.cramjam
- python313Packages.crewai
- python313Packages.csvw
- python313Packages.daft
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-target
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.fastavro
- python313Packages.fastparquet
- python313Packages.flow-record
- python313Packages.flower
- python313Packages.flowlogs-reader
- python313Packages.frictionless
- python313Packages.hdfs
- python313Packages.intake-parquet
- python313Packages.kafka-python
- python313Packages.kokoro
- python313Packages.kombu
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.layoutparser
- python313Packages.lida
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-command-r
- python313Packages.llm-sentence-transformers
- python313Packages.llmx
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.misaki
- python313Packages.mlcroissant
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mplhep
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.parquet
- python313Packages.parsedmarc
- python313Packages.pdfplumber
- python313Packages.phonemizer
- python313Packages.pins
- python313Packages.pyiceberg
- python313Packages.pypasser
- python313Packages.pytest-celery
- python313Packages.python-snappy
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.speechrecognition
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.svgdigitizer
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.syne-tune
- python313Packages.tami4edgeapi
- python313Packages.tenant-schemas-celery
- python313Packages.txtai
- python313Packages.uproot
- python314Packages.apache-beam
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.cohere
- python314Packages.confluent-kafka
- python314Packages.cramjam
- python314Packages.crewai
- python314Packages.csvw
- python314Packages.daft
- python314Packages.dissect-cobaltstrike
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.fastavro
- python314Packages.fastparquet
- python314Packages.flow-record
- python314Packages.flower
- python314Packages.flowlogs-reader
- python314Packages.frictionless
- python314Packages.hdfs
- python314Packages.intake-parquet
- python314Packages.kafka-python
- python314Packages.kokoro
- python314Packages.kombu
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.layoutparser
- python314Packages.lida
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-command-r
- python314Packages.llm-sentence-transformers
- python314Packages.llmx
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.misaki
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mplhep
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.parquet
- python314Packages.parsedmarc
- python314Packages.pdfplumber
- python314Packages.phonemizer
- python314Packages.pins
- python314Packages.pyiceberg
- python314Packages.pypasser
- python314Packages.pytest-celery
- python314Packages.python-snappy
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.speechrecognition
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.svgdigitizer
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tami4edgeapi
- python314Packages.tenant-schemas-celery
- python314Packages.txtai
- python314Packages.uproot
- swh
- tests.home-assistant-components.tami4
- tocpdf
- weblate
- wifite2

---

Error logs: `x86_64-linux`

python313Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 861, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 849, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 65 tests in 1.244s

FAILED (failures=12, errors=4, skipped=2)</pre>

python314Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 63 tests in 1.816s

FAILED (failures=10, errors=3, skipped=2)</pre>

weblate
<pre>ERROR weblate/wladmin/tests.py::AdminTest::test_ssh - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::AdminTest::test_create_project - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_empty_billing_workspace_project_url_checks_current_billing - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::AdminTest::test_ssh_add - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_empty_workspace_is_not_visible - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::AdminTest::test_ssh_generate - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_empty_workspace_is_visible_to_site_admin - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_project_breadcrumbs_include_workspace - django.db.utils.OperationalError: out of shared memory
=== 4360 passed, 596 skipped, 29 warnings, 3907 errors in 228.24s (0:03:48) ====
stopping postgresql
waiting for server to shut down....2026-08-22 20:56:34.032 UTC [3568] LOG:  received fast shutdown request
2026-08-22 20:56:34.033 UTC [3568] LOG:  aborting any active transactions
2026-08-22 20:56:34.034 UTC [3568] LOG:  background worker &quot;logical replication launcher&quot; (PID 3577) exited with exit code 1
2026-08-22 20:56:34.329 UTC [3572] LOG:  checkpoint complete: wrote 1064 buffers (6.5%), wrote 14 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=155.108 s, sync=0.224 s, total=155.419 s; sync files=78883, longest=0.001 s, average=0.001 s; distance=533101 kB, estimate=533101 kB; lsn=0/3862DB40, redo lsn=0/220011C8
2026-08-22 20:56:34.332 UTC [3572] LOG:  shutting down
2026-08-22 20:56:34.332 UTC [3572] LOG:  checkpoint starting: shutdown immediate
2026-08-22 20:56:34.945 UTC [3572] LOG:  checkpoint complete: wrote 3884 buffers (23.7%), wrote 17 SLRU buffers; 0 WAL file(s) added, 0 removed, 22 recycled; write=0.022 s, sync=0.340 s, total=0.613 s; sync files=1211, longest=0.001 s, average=0.001 s; distance=366770 kB, estimate=516468 kB; lsn=0/3862DBB8, redo lsn=0/3862DBB8
2026-08-22 20:56:34.979 UTC [3568] LOG:  database system is shut down
 done
server stopped</pre>

---

python313Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/zbmvgni6v5zb58mad6j14zga05wx5k57-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 861, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/zbmvgni6v5zb58mad6j14zga05wx5k57-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 849, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 65 tests in 4.452s

FAILED (failures=12, errors=4, skipped=2)</pre>

python314Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3inr3nxzqarhb9rh1z7s2s20j8c0395h-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3inr3nxzqarhb9rh1z7s2s20j8c0395h-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 63 tests in 5.505s

FAILED (failures=10, errors=3, skipped=2)</pre>
