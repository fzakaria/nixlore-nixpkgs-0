From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Sun, 11 Jan 2026 23:57:01 +0000
Message-ID: <479175.c3736428579@nixpkgs.nixlore.dev>
In-Reply-To: <479175@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#issuecomment-3736428579
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `*-linux` failures look unrelated at first glance, except maybe sanic-ext, but upstream probably needs to release a version with Python 3.14 compatibility anyway before it can work.

The `*-darwin` failures look annoying, not sure I can do much about most of the failing tests. @p0lyw0lf I'd appreciate your opinion here.

## `nixpkgs-review` result for [#479175](https://github.com/NixOS/nixpkgs/pull/479175)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479175`
Commit: [`7141412bce664e6c495de5bcd8cfae9530217675`](https://github.com/NixOS/nixpkgs/commit/7141412bce664e6c495de5bcd8cfae9530217675) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7141412bce664e6c495de5bcd8cfae9530217675..pull/479175/head))
Merge: [`b220f8de730f7d3427912d422844e05bd14b51d0`](https://github.com/NixOS/nixpkgs/commit/b220f8de730f7d3427912d422844e05bd14b51d0)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/20903203463

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 8 packages failed to build:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.elastic-apm
- python314Packages.elastic-apm.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist

  :white_check_mark: 95 packages built:

- dyndnsc
- dyndnsc.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.elastic-apm
- python313Packages.elastic-apm.dist
- python313Packages.entrance
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.entrance.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist
- python313Packages.json-logging
- python313Packages.json-logging.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.sanic
- python313Packages.sanic-auth
- python313Packages.sanic-auth.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.sanic-testing
- python313Packages.sanic-testing.dist
- python313Packages.sanic-testing.testsout
- python313Packages.sanic.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python313Packages.tracerite
- python313Packages.tracerite.dist
- python314Packages.dockerflow
- python314Packages.dockerflow.dist
- python314Packages.entrance
- python314Packages.entrance-with-router-features
- python314Packages.entrance-with-router-features.dist
- python314Packages.entrance.dist
- python314Packages.json-logging
- python314Packages.json-logging.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.sanic
- python314Packages.sanic-auth
- python314Packages.sanic-auth.dist
- python314Packages.sanic-testing
- python314Packages.sanic-testing.dist
- python314Packages.sanic-testing.testsout
- python314Packages.sanic.dist
- python314Packages.tracerite
- python314Packages.tracerite.dist

---

Error logs: `x86_64-linux`

python314Packages.cloudevents
<pre>/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py:555: in prepare
    self.populate_validators()
/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py:829: in populate_validators
    *(get_validators() if get_validators else list(find_validators(self.type_, self.model_config))),
                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/validators.py:768: in find_validators
    raise RuntimeError(f&#x27;no validator found for {type_}, see `arbitrary_types_allowed` in Config&#x27;)
E   RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedType&#x27;&gt;, see `arbitrary_types_allowed` in Config
=============================== warnings summary ===============================
cloudevents/tests/test_pydantic_cloudevent.py:19
  /build/source/cloudevents/tests/test_pydantic_cloudevent.py:19: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1 import ValidationError as PydanticV1ValidationError

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR cloudevents/tests/test_pydantic_cloudevent.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
ERROR cloudevents/tests/test_pydantic_conversions.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
ERROR cloudevents/tests/test_pydantic_events.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 3 errors in 3.17s =========================</pre>

python314Packages.elastic-apm
<pre>
  Traceback (most recent call last):
    File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/gzip.py&quot;, line 390, in close
      fileobj.write(self.compress.flush())
      ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  ValueError: I/O operation on closed file.

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[1-0-expected5] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[19-5-expected4] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[2-5-expected2] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[10-5-expected0] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[21-0-expected6] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[20-5-expected3] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[1-5-expected1] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
=== 7 failed, 696 passed, 50 skipped, 132 deselected, 377 warnings in 51.71s ===</pre>

python314Packages.sanic-ext
<pre>  /nix/store/9rph38mhr1spn2295i0yqi40m17bh8r2-python3.14-aiofiles-24.1.0/lib/python3.14/site-packages/aiofiles/base.py:66: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    await get_running_loop().run_in_executor(

tests/extra/test_validation_pydantic.py::test_success_validate_form_custom_message
  /build/source/tests/extra/test_validation_pydantic.py:127: PydanticDeprecatedSince20: The `dict` method is deprecated; use `model_dump` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return json(body.dict())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/extensions/openapi/test_model_fields.py::test_models[FooStruct] - AssertionError: assert {&#x27;items&#x27;: {&#x27;f...ype&#x27;: &#x27;array&#x27;} == {&#x27;items&#x27;: {&#x27;f...yp...
FAILED tests/extensions/openapi/test_model_spec.py::test_pydantic_base_model[AlertResponseMsgspecBaseModel-True] - AssertionError: assert &#x27;AlertMsgspecBaseModel&#x27; in {&#x27;AlertResponseMsgspecBas...
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Literal0] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Literal1] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Union] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal_3_10[_msgspec_spec] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation_msgspec.py::test_should_hydrate - TypeError: got an unexpected keyword argument &#x27;name&#x27;
FAILED tests/extra/test_validation_msgspec.py::test_validate_json - assert 500 == 200
FAILED tests/extra/test_validation_msgspec.py::test_validate_form - assert 500 == 200
FAILED tests/extra/test_validation_msgspec.py::test_validate_query - assert 500 == 200
========= 10 failed, 509 passed, 3 deselected, 1216 warnings in 17.36s =========</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 10 packages failed to build:

- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.elastic-apm
- python314Packages.elastic-apm.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist

  :white_check_mark: 91 packages built:

- dyndnsc
- dyndnsc.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.elastic-apm
- python313Packages.elastic-apm.dist
- python313Packages.entrance
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.entrance.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist
- python313Packages.json-logging
- python313Packages.json-logging.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.sanic
- python313Packages.sanic-auth
- python313Packages.sanic-auth.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.sanic-testing
- python313Packages.sanic-testing.dist
- python313Packages.sanic-testing.testsout
- python313Packages.sanic.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python313Packages.tracerite
- python313Packages.tracerite.dist
- python314Packages.dockerflow
- python314Packages.dockerflow.dist
- python314Packages.entrance
- python314Packages.entrance-with-router-features
- python314Packages.entrance-with-router-features.dist
- python314Packages.entrance.dist
- python314Packages.json-logging
- python314Packages.json-logging.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.sanic
- python314Packages.sanic-auth
- python314Packages.sanic-auth.dist
- python314Packages.sanic-testing
- python314Packages.sanic-testing.dist
- python314Packages.sanic-testing.testsout
- python314Packages.sanic.dist
- python314Packages.tracerite
- python314Packages.tracerite.dist

---

Error logs: `aarch64-linux`

python313Packages.slack-bolt
<pre>  and will lead to errors in the future.
  If you want to request an asyncio event loop with a scope other than function
  scope, use the &quot;loop_scope&quot; argument to the asyncio mark when marking the tests.
  If you want to return different types of event loops, use the event_loop_policy
  fixture.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
========= 739 passed, 72 deselected, 404 warnings in 122.40s (0:02:02) =========
on_error invoked (error: ConnectionRefusedError, message: [Errno 111] Connection refused)
--- Logging error ---
Fatal Python error: _enter_buffered_busy: could not acquire lock for &lt;_io.BufferedWriter name=&#x27;&lt;stderr&gt;&#x27;&gt; at interpreter shutdown, possibly due to daemon threads
Python runtime state: finalizing (tstate=0x0000fffff7f3e2b0)

Current thread 0x0000fffff7ff4ec0 (most recent call first):
  &lt;no Python frame&gt;

Extension modules: _brotli, backports.zstd._zstd, yaml._yaml, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, markupsafe._speedups, falcon.constants, falcon.util.deprecation, falcon.status_codes, falcon.cyutil.uri, falcon.util.uri, falcon.uri, falcon.cyutil.misc, falcon.util.misc, falcon.http_error, falcon.errors, falcon.util.mediatypes, falcon.util.structures, falcon.util.time, falcon.cyutil.reader, falcon._typing, falcon.request_helpers, falcon.forwarded, falcon.typing, falcon.media.base, falcon.media.json, falcon.stream, falcon.media.multipart, falcon.media.urlencoded, falcon.media.handlers, falcon.media.msgpack, falcon.request, falcon.response_helpers, falcon.response, falcon.app_helpers, falcon.routing.converters, falcon.routing.util, falcon.routing.compiled, falcon.routing.static, falcon.http_status, falcon.middleware, falcon.app, falcon.redirects, falcon.version, falcon.asgi_spec, zope.interface._zope_interface_coptimizations, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, _cffi_backend, frozenlist._frozenlist, ujson, tornado.speedups, websockets.speedups, uvloop.loop, httptools.parser.parser, httptools.parser.url_parser (total: 62)
/nix/store/r6fnam8cypvg0ik6jfd84al9q49v6nwc-pytest-check-hook/nix-support/setup-hook: line 23:   855 Aborted                    (core dumped) /nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.cloudevents
<pre>/nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py:555: in prepare
    self.populate_validators()
/nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py:829: in populate_validators
    *(get_validators() if get_validators else list(find_validators(self.type_, self.model_config))),
                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/validators.py:768: in find_validators
    raise RuntimeError(f&#x27;no validator found for {type_}, see `arbitrary_types_allowed` in Config&#x27;)
E   RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedType&#x27;&gt;, see `arbitrary_types_allowed` in Config
=============================== warnings summary ===============================
cloudevents/tests/test_pydantic_cloudevent.py:19
  /build/source/cloudevents/tests/test_pydantic_cloudevent.py:19: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1 import ValidationError as PydanticV1ValidationError

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR cloudevents/tests/test_pydantic_cloudevent.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
ERROR cloudevents/tests/test_pydantic_conversions.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
ERROR cloudevents/tests/test_pydantic_events.py - RuntimeError: no validator found for &lt;class &#x27;pydantic.v1.fields.UndefinedTy...
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 3 errors in 0.95s =========================</pre>

python314Packages.elastic-apm
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[1-0-expected5] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[19-5-expected4] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[2-5-expected2] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[21-0-expected6] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[20-5-expected3] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[10-5-expected0] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
FAILED tests/utils/stacks/tests.py::test_get_lines_from_loader[1-5-expected1] - AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;
=== 7 failed, 696 passed, 50 skipped, 132 deselected, 376 warnings in 43.55s ===
/nix/store/haq7fax3189xis06jsd752zarx77ddq7-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while finalizing file &lt;gzip on 0xfffff0ac62c0&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/python3.14/gzip.py&quot;, line 390, in close
    fileobj.write(self.compress.flush())
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ValueError: I/O operation on closed file.

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))</pre>

python314Packages.sanic-ext
<pre>  /nix/store/payin7picvqffmamdj4gvfbhv51qhidh-python3.14-aiofiles-24.1.0/lib/python3.14/site-packages/aiofiles/base.py:66: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    await get_running_loop().run_in_executor(

tests/extra/test_validation_pydantic.py::test_success_validate_form_custom_message
  /build/source/tests/extra/test_validation_pydantic.py:127: PydanticDeprecatedSince20: The `dict` method is deprecated; use `model_dump` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return json(body.dict())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/extensions/openapi/test_model_fields.py::test_models[FooStruct] - AssertionError: assert {&#x27;items&#x27;: {&#x27;f...ype&#x27;: &#x27;array&#x27;} == {&#x27;items&#x27;: {&#x27;f...yp...
FAILED tests/extensions/openapi/test_model_spec.py::test_pydantic_base_model[AlertResponseMsgspecBaseModel-True] - AssertionError: assert &#x27;AlertMsgspecBaseModel&#x27; in {&#x27;AlertResponseMsgspecBas...
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Literal0] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Literal1] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal[_msgspec_spec-Union] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation.py::test_literal_3_10[_msgspec_spec] - AssertionError: assert &#x27;⚠️ 500 — Int...continue.\n\n&#x27; == &#x27;foo&#x27;
FAILED tests/extra/test_validation_msgspec.py::test_should_hydrate - TypeError: got an unexpected keyword argument &#x27;name&#x27;
FAILED tests/extra/test_validation_msgspec.py::test_validate_json - assert 500 == 200
FAILED tests/extra/test_validation_msgspec.py::test_validate_form - assert 500 == 200
FAILED tests/extra/test_validation_msgspec.py::test_validate_query - assert 500 == 200
========= 10 failed, 509 passed, 3 deselected, 1216 warnings in 14.79s =========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 81 packages failed to build:

- dyndnsc
- dyndnsc.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.elastic-apm
- python313Packages.elastic-apm.dist
- python313Packages.entrance
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.entrance.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist
- python313Packages.json-logging
- python313Packages.json-logging.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.sanic
- python313Packages.sanic-auth
- python313Packages.sanic-auth.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.sanic-testing
- python313Packages.sanic-testing.dist
- python313Packages.sanic-testing.testsout
- python313Packages.sanic.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.dockerflow
- python314Packages.dockerflow.dist
- python314Packages.elastic-apm
- python314Packages.elastic-apm.dist
- python314Packages.entrance
- python314Packages.entrance-with-router-features
- python314Packages.entrance-with-router-features.dist
- python314Packages.entrance.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist
- python314Packages.json-logging
- python314Packages.json-logging.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.sanic
- python314Packages.sanic-auth
- python314Packages.sanic-auth.dist
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist
- python314Packages.sanic-testing
- python314Packages.sanic-testing.dist
- python314Packages.sanic-testing.testsout
- python314Packages.sanic.dist

  :white_check_mark: 4 packages built:

- python313Packages.tracerite
- python313Packages.tracerite.dist
- python314Packages.tracerite
- python314Packages.tracerite.dist

---

Error logs: `aarch64-darwin`

python313Packages.sanic
<pre>tests/test_websockets.py::test_ws_frame_put_message_into_queue[0]
tests/test_websockets.py::test_ws_frame_put_message_into_queue[1]
tests/test_websockets.py::test_ws_frame_put_message_into_queue[2]
  /nix/build/nix-10605-2047750043/source/sanic/server/websockets/frame.py:292: RuntimeWarning: coroutine &#x27;AsyncMockMixin._execute_mock_call&#x27; was never awaited
    self.message_fetched.clear()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_daemon.py::test_validate_group_sets_gid - sanic.worker.daemon.DaemonError: Group &#x27;root&#x27; does not exist
ERROR test_unix_socket.py::test_invalid_paths[.] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_invalid_paths[no-such-directory/sanictest.sock] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_dont_replace_file - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_dont_follow_symlink - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_socket_deleted_while_running - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_socket_replaced_with_file - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_unix_connection - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
ERROR test_unix_socket.py::test_unix_connection_multiple_workers - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/sanictest.sock&#x27;
= 1 failed, 1823 passed, 11 skipped, 26 deselected, 3 xfailed, 6 xpassed, 929 warnings, 8 errors in 133.69s (0:02:13) =</pre>

python314Packages.sanic
<pre>tests/test_websockets.py::test_ws_frame_put_message_into_queue[0]
tests/test_websockets.py::test_ws_frame_put_message_into_queue[1]
tests/test_websockets.py::test_ws_frame_put_message_into_queue[2]
  /nix/build/nix-10605-2047750044/source/sanic/server/websockets/frame.py:292: RuntimeWarning: coroutine &#x27;AsyncMockMixin._execute_mock_call&#x27; was never awaited
    self.message_fetched.clear()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_bad_request.py::test_bad_request_response - OSError: [Errno 48] Address already in use
FAILED test_daemon.py::test_validate_group_sets_gid - sanic.worker.daemon.DaemonError: Group &#x27;root&#x27; does not exist
FAILED test_signal_handlers.py::test_register_system_signals - OSError: [Errno 48] Address already in use
FAILED test_tls.py::test_ssl_in_multiprocess_mode - OSError: [Errno 48] Address already in use
FAILED test_tls.py::test_ssl_in_multiprocess_mode_password - OSError: [Errno 48] Address already in use
FAILED worker/test_multiplexer.py::test_has_multiplexer_default - OSError: [Errno 48] Address already in use
FAILED worker/test_multiplexer.py::test_not_have_multiplexer_single - OSError: [Errno 48] Address already in use
FAILED worker/test_startup.py::test_get_context[None-linux-spawn] - AssertionError: assert &#x27;fork&#x27; == &#x27;spawn&#x27;
FAILED worker/test_startup.py::test_get_context[None-other-spawn] - AssertionError: assert &#x27;fork&#x27; == &#x27;spawn&#x27;
= 9 failed, 1823 passed, 11 skipped, 26 deselected, 3 xfailed, 6 xpassed, 6411 warnings in 132.77s (0:02:12) =</pre>
