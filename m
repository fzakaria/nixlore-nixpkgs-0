From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Wed, 08 Apr 2026 22:56:11 +0000
Message-ID: <498050.c4210222366@nixpkgs.nixlore.dev>
In-Reply-To: <498050@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050#issuecomment-4210222366
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498050 --package-regex python313Packages\.opentelemetry.*`
Commit: `ca8c9c59791522eb5f69fd469445d5a44fd1730a`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.opentelemetry-instrumentation-botocore.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.opentelemetry-instrumentation-fastapi
- python313Packages.opentelemetry-instrumentation-fastapi.dist
- python313Packages.opentelemetry-instrumentation-logging
- python313Packages.opentelemetry-instrumentation-logging.dist
- python313Packages.opentelemetry-instrumentation-requests
- python313Packages.opentelemetry-instrumentation-requests.dist

  :white_check_mark: 60 packages built:

- python313Packages.opentelemetry-api
- python313Packages.opentelemetry-api.dist
- python313Packages.opentelemetry-distro
- python313Packages.opentelemetry-distro.dist
- python313Packages.opentelemetry-exporter-otlp
- python313Packages.opentelemetry-exporter-otlp-proto-common
- python313Packages.opentelemetry-exporter-otlp-proto-common.dist
- python313Packages.opentelemetry-exporter-otlp-proto-grpc
- python313Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python313Packages.opentelemetry-exporter-otlp-proto-http
- python313Packages.opentelemetry-exporter-otlp-proto-http.dist
- python313Packages.opentelemetry-exporter-otlp.dist
- python313Packages.opentelemetry-exporter-prometheus
- python313Packages.opentelemetry-exporter-prometheus.dist
- python313Packages.opentelemetry-instrumentation
- python313Packages.opentelemetry-instrumentation-aiohttp-client
- python313Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python313Packages.opentelemetry-instrumentation-asgi
- python313Packages.opentelemetry-instrumentation-asgi.dist
- python313Packages.opentelemetry-instrumentation-dbapi
- python313Packages.opentelemetry-instrumentation-dbapi.dist
- python313Packages.opentelemetry-instrumentation-django
- python313Packages.opentelemetry-instrumentation-django.dist
- python313Packages.opentelemetry-instrumentation-flask
- python313Packages.opentelemetry-instrumentation-flask.dist
- python313Packages.opentelemetry-instrumentation-grpc
- python313Packages.opentelemetry-instrumentation-grpc.dist
- python313Packages.opentelemetry-instrumentation-httpx
- python313Packages.opentelemetry-instrumentation-httpx.dist
- python313Packages.opentelemetry-instrumentation-psycopg2
- python313Packages.opentelemetry-instrumentation-psycopg2.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.opentelemetry-instrumentation-sqlalchemy
- python313Packages.opentelemetry-instrumentation-sqlalchemy.dist
- python313Packages.opentelemetry-instrumentation-sqlite3
- python313Packages.opentelemetry-instrumentation-sqlite3.dist
- python313Packages.opentelemetry-instrumentation-system-metrics
- python313Packages.opentelemetry-instrumentation-system-metrics.dist
- python313Packages.opentelemetry-instrumentation-threading
- python313Packages.opentelemetry-instrumentation-threading.dist
- python313Packages.opentelemetry-instrumentation-urllib3
- python313Packages.opentelemetry-instrumentation-urllib3.dist
- python313Packages.opentelemetry-instrumentation-wsgi
- python313Packages.opentelemetry-instrumentation-wsgi.dist
- python313Packages.opentelemetry-instrumentation.dist
- python313Packages.opentelemetry-propagator-aws-xray
- python313Packages.opentelemetry-propagator-aws-xray.dist
- python313Packages.opentelemetry-proto
- python313Packages.opentelemetry-proto.dist
- python313Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp.dist
- python313Packages.opentelemetry-sdk
- python313Packages.opentelemetry-sdk.dist
- python313Packages.opentelemetry-semantic-conventions
- python313Packages.opentelemetry-semantic-conventions.dist
- python313Packages.opentelemetry-test-utils
- python313Packages.opentelemetry-test-utils.dist
- python313Packages.opentelemetry-util-http
- python313Packages.opentelemetry-util-http.dist

---

Error logs: `x86_64-linux`

python313Packages.opentelemetry-instrumentation-botocore
<pre>tests/test_botocore_instrumentation.py:112: in assert_span
    self.assertSpanHasAttributes(span, expected)
/nix/store/xg3y4id5438kgdw4dx2rl9z0van22vdp-python3.13-opentelemetry-test-utils-0.61b0/lib/python3.13/site-packages/opentelemetry/test/test_base.py:85: in assertSpanHasAttributes
    self.assertEqual(val, span.attributes[key])
E   AssertionError: &#x27;fdcdcab1-ae5c-489e-9c33-4637c5dda355&#x27; != &#x27;request-id&#x27;
E   - fdcdcab1-ae5c-489e-9c33-4637c5dda355
E   + request-id
=============================== warnings summary ===============================
../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-u7xoiqbk&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-nt44k4ka&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_botocore_lambda.py:128: Docker error, unblocking builds for now.
= 3 failed, 128 passed, 1 skipped, 1 deselected, 2 warnings, 3 subtests passed in 8.42s =</pre>

python313Packages.opentelemetry-instrumentation-fastapi
<pre>E       AssertionError: fastapi_middleware_astack not found in request scope

/nix/store/fp9gbvfybsvfik2mjj7mxzjssg01dwx6-python3.13-fastapi-0.128.0/lib/python3.13/site-packages/fastapi/routing.py:274: AssertionError
------------------------------ Captured log call -------------------------------
ERROR    opentelemetry.instrumentation.fastapi:__init__.py:336 Skipping FastAPI instrumentation due to unexpected middleware stack: expected ServerErrorMiddleware, got &lt;class &#x27;fastapi.routing.APIRouter&#x27;&gt;
=============================== warnings summary ===============================
../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-1gl10u1y&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-fxwdm1ac&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [4] ../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: TestBaseManualFastAPI is an abstract base class
SKIPPED [1] ../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: TestBaseAutoFastAPI is an abstract base class
SKIPPED [1] tests/test_fastapi_instrumentation.py:2386: Use test_fastapi_unhandled_exception_both_semconv instead
=== 1 failed, 97 passed, 6 skipped, 2 warnings, 12 subtests passed in 1.44s ====</pre>

python313Packages.opentelemetry-instrumentation-logging
<pre>&gt;       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, subtests, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
&gt;       use &#x27;pytest --fixtures [testpath]&#x27; for help on them.

/build/source/instrumentation/opentelemetry-instrumentation-logging/benchmarks/test_benchmark_logging_handler.py:42
=============================== warnings summary ===============================
instrumentation/opentelemetry-instrumentation-logging/tests/test_handler.py::TestLoggingHandler::test_logging_handler_without_env_var_uses_default_limit
instrumentation/opentelemetry-instrumentation-logging/tests/test_handler.py::TestLoggingHandler::test_otel_attribute_count_limit_includes_code_attributes
instrumentation/opentelemetry-instrumentation-logging/tests/test_handler.py::TestLoggingHandler::test_otel_attribute_count_limit_respected_in_logging_handler
  &lt;string&gt;:7: LogRecordDroppedAttributesWarning: Log record attributes were dropped due to limits

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-8iiw5dxn&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-ef4x_7rw&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=================== 45 passed, 5 warnings, 4 errors in 0.28s ===================</pre>

python313Packages.opentelemetry-instrumentation-requests
<pre>        )
E       AssertionError: mappingproxy({&#x27;http.method&#x27;: &#x27;GET&#x27;, &#x27;http[134 chars]o!&#x27;}) != {&#x27;http.method&#x27;: &#x27;GET&#x27;, &#x27;http.url&#x27;: &#x27;http:[120 chars]2.3&#x27;}

tests/test_requests_integration.py:548: AssertionError
=============================== warnings summary ===============================
instrumentation/opentelemetry-instrumentation-requests/tests/test_requests_integration.py: 62 warnings
instrumentation/opentelemetry-instrumentation-requests/tests/test_user_agent_synthetic.py: 12 warnings
  /nix/store/3054iyfz50i5ivbbqa8jqiw4fidc4xwk-python3.13-httpretty-1.1.4/lib/python3.13/site-packages/httpretty/core.py:1080: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    now = datetime.utcnow()

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-hte576a9&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wavm4b318kvk7xqy7qfam86i0r8znz1n-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-cb0j36_e&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================== 22 failed, 58 passed, 76 warnings in 1.62s ==================</pre>
