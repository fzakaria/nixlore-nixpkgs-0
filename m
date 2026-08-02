From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Sun, 02 Aug 2026 20:30:33 +0000
Message-ID: <545857.c5160206249@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#issuecomment-5160206249
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545857`
Commit: `929d0ab63ea3268888e01a34552e187f2c72455b`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- materialize
- python313Packages.celery-redbeat
- python314Packages.celery-redbeat
- qemu_full
- sambaFull (samba4Full)

  :white_check_mark: 96 packages built:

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
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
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
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- rdkafka
- restate
- rsyslog
- rustus
- swh
- syslogng
- vector
- weblate

---

Error logs: `x86_64-linux`

materialize
<pre>        |    ^~~~~~~
  In file included from /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/bits/libc-header-start.h:33,
                   from /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/math.h:27,
                   from include/jemalloc/internal/jemalloc_internal_decls.h:4,
                   from include/jemalloc/internal/jemalloc_preamble.h:5,
                   from src/ticker.c:1:
  /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/features.h:435:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
    435 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
        |    ^~~~~~~
  src/malloc_io.c: In function &#x27;buferror&#x27;:
  src/malloc_io.c:107:16: error: returning &#x27;char *&#x27; from a function with return type &#x27;int&#x27; makes integer from pointer without a cast [-Wint-conversion]
    107 |         return strerror_r(err, buf, buflen);
        |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  make: *** [Makefile:478: src/malloc_io.sym.o] Error 1
  make: *** Waiting for unfinished jobs....

  thread &#x27;main&#x27; (6715) panicked at /build/materialize-0.87.2-vendor/source-registry-0/tikv-jemalloc-sys-0.5.2+5.3.0-patched/build.rs:330:9:
  command did not execute successfully: cd &quot;/build/source/target/release/build/tikv-jemalloc-sys-af5bd42cc3b09353/out/build&quot; &amp;&amp; &quot;make&quot; &quot;-j&quot; &quot;64&quot;
  expected success, got: exit status: 2
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

python313Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>

python314Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>
