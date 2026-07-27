From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Mon, 27 Jul 2026 14:05:51 +0000
Message-ID: <545857.c5092352666@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#issuecomment-5092352666
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545857`
Commit: `a3f17d2079f85e0e72b0d1670e0a522d32b15fbe`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- materialize
- python313Packages.celery-redbeat
- python314Packages.celery-redbeat
- qemu_full
- restate
- sambaFull (samba4Full)
- weblate

  :white_check_mark: 103 packages built:

- collectd
- dvc
- dvc-with-remotes
- fluent-bit
- froide
- froide-govplan
- haskellPackages.cloudevents-haskell
- haskellPackages.haskakafka
- haskellPackages.hs-opentelemetry-instrumentation-hw-kafka-client
- haskellPackages.hw-kafka-client
- inventree
- kafka-delta-ingest
- kcat
- lasuite-docs
- lasuite-drive
- lasuite-meet
- libserdes
- mlflow-server
- modern-cpp-kafka
- ntopng
- paperless-ngx
- parseable
- php82Extensions.rdkafka
- php83Extensions.rdkafka
- phpExtensions.rdkafka (php84Extensions.rdkafka)
- php85Extensions.rdkafka
- pmacct
- pretalx
- pretix
- python313Packages.cel-python
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.confluent-kafka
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
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.sagemaker-mlflow
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tenant-schemas-celery
- python314Packages.cel-python
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-singleton
- python314Packages.confluent-kafka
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
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.sagemaker-mlflow
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- rdkafka
- rsyslog
- rustus
- swh
- syslogng
- vector

---

Error logs: `x86_64-linux`

materialize
<pre>  src/malloc_io.c: In function &#x27;buferror&#x27;:
  src/malloc_io.c:107:16: error: returning &#x27;char *&#x27; from a function with return type &#x27;int&#x27; makes integer from pointer without a cast [-Wint-conversion]
    107 |         return strerror_r(err, buf, buflen);
        |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  make: *** [Makefile:479: src/malloc_io.sym.o] Error 1
  make: *** Waiting for unfinished jobs....
  In file included from /nix/store/m2v7vwf2fvgylww97i34kc34z2yxv4h1-glibc-2.42-67-dev/include/bits/libc-header-start.h:33,
                   from /nix/store/m2v7vwf2fvgylww97i34kc34z2yxv4h1-glibc-2.42-67-dev/include/math.h:27,
                   from include/jemalloc/internal/jemalloc_internal_decls.h:4,
                   from include/jemalloc/internal/jemalloc_preamble.h:5,
                   from src/nstime.c:1:
  /nix/store/m2v7vwf2fvgylww97i34kc34z2yxv4h1-glibc-2.42-67-dev/include/features.h:435:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
    435 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
        |    ^~~~~~~

  thread &#x27;main&#x27; (7844) panicked at /build/materialize-0.87.2-vendor/source-registry-0/tikv-jemalloc-sys-0.5.2+5.3.0-patched/build.rs:330:9:
  command did not execute successfully: cd &quot;/build/source/target/release/build/tikv-jemalloc-sys-809310112ead71ec/out/build&quot; &amp;&amp; &quot;make&quot; &quot;-j&quot; &quot;4&quot;
  expected success, got: exit status: 2
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

python313Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>

python314Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>

restate
<pre>    2026-07-27T12:59:13.419364Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:18.419363Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:23.419363Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:28.419361Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:33.419361Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:38.420363Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:43.419420Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:48.419361Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:53.419361Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB
    2026-07-27T12:59:58.419362Z  WARN restate_types::config::worker: PartitionStore rocksdb_memory_budget is not set, defaulting to 32.0 MiB

    (test timed out)

------------
     Summary [ 297.276s] 527/1347 tests run: 524 passed (1 slow), 3 timed out, 25 skipped
     TIMEOUT [ 180.026s] restate-bifrost bifrost::tests::appends_correctly_handle_reconfiguration
     TIMEOUT [ 180.210s] restate-bifrost providers::local_loglet::tests::local_loglet_append_after_seal_concurrent
     TIMEOUT [ 180.007s] restate-server::replicated_loglet tests::three_logserver_append_after_seal_concurrent
warning: 820/1347 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>

weblate
<pre>31.29s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_deleted_stale_unit
31.09s call     weblate/trans/tests/test_selenium.py::SeleniumTests::test_add_component
30.99s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_api
30.67s call     weblate/gitexport/tests.py::GitCloneShallowTest::test_fetch_from_upstream_clone_with_newer_local_history
30.36s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_new_unit
28.93s call     weblate/trans/tests/test_component.py::ComponentTest::test_switch_branch_mercurial
28.23s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_rebase
26.11s call     weblate/trans/tests/test_selenium.py::SeleniumTests::test_js_assets_are_loaded
=========================== short test summary info ============================
FAILED weblate/trans/tests/test_edit.py::EditComplexTest::test_remove_unit - weblate.vcs.base.RepositoryCommandError: fatal: destination path &#x27;/build/so...
==== 1 failed, 8142 passed, 720 skipped, 37 warnings in 2413.21s (0:40:13) =====
stopping postgresql
waiting for server to shut down....2026-07-27 12:28:58.129 UTC [3570] LOG:  received fast shutdown request
2026-07-27 12:28:58.909 UTC [3570] LOG:  aborting any active transactions
2026-07-27 12:28:58.911 UTC [3570] LOG:  background worker &quot;logical replication launcher&quot; (PID 3581) exited with exit code 1
....................2026-07-27 12:29:18.651 UTC [3574] LOG:  checkpoint complete: wrote 1047 buffers (6.4%), wrote 6 SLRU buffers; 0 WAL file(s) added, 1 removed, 0 recycled; write=90.184 s, sync=18.878 s, total=110.026 s; sync files=296, longest=4.544 s, average=0.064 s; distance=21692 kB, estimate=115898 kB; lsn=0/2A6574C8, redo lsn=0/29DD0710
2026-07-27 12:29:18.652 UTC [3574] LOG:  shutting down
2026-07-27 12:29:19.023 UTC [3574] LOG:  checkpoint starting: shutdown immediate
....................................... failed
pg_ctl: server does not shut down</pre>
