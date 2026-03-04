From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tracerite: enable tests, fix license
Date: Wed, 04 Mar 2026 09:21:52 +0000
Message-ID: <493785.c3996276251@nixpkgs.nixlore.dev>
In-Reply-To: <493785@nixpkgs.nixlore.dev>
References: <493785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493785#issuecomment-3996276251
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493785`
Commit: `6e178d4b2a76237c3217d0a8dc3b7f9b2e04422b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 6 packages failed to build:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.elastic-apm
- python314Packages.elastic-apm.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist

  :white_check_mark: 99 packages built:

- dyndnsc
- dyndnsc.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.cross-web
- python313Packages.cross-web.dist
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
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist
- python314Packages.sanic-testing
- python314Packages.sanic-testing.dist
- python314Packages.sanic-testing.testsout
- python314Packages.sanic.dist
- python314Packages.tracerite
- python314Packages.tracerite.dist

---

Error logs: `x86_64-linux`

python314Packages.cloudevents
<pre>/nix/store/k58qxcll13r724x4pb2fs40bj8rwz6sq-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py:555: in prepare
    self.populate_validators()
/nix/store/k58qxcll13r724x4pb2fs40bj8rwz6sq-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py:829: in populate_validators
    *(get_validators() if get_validators else list(find_validators(self.type_, self.model_config))),
                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/k58qxcll13r724x4pb2fs40bj8rwz6sq-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/validators.py:768: in find_validators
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
========================= 1 warning, 3 errors in 4.38s =========================</pre>

python314Packages.elastic-apm
<pre>/nix/store/sf0pjg0059irxx504vamnv50c4ddjmqp-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while finalizing file &lt;gzip on 0x7fffe86133a0&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/gzip.py&quot;, line 390, in close
    fileobj.write(self.compress.flush())
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ValueError: I/O operation on closed file.

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
/nix/store/sf0pjg0059irxx504vamnv50c4ddjmqp-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while finalizing file &lt;gzip on 0x7ffff2cd1900&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/gzip.py&quot;, line 390, in close
    fileobj.write(self.compress.flush())
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ValueError: I/O operation on closed file.

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))</pre>
