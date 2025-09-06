From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chalice: 1.28.0 -> 1.32.0
Date: Sat, 06 Sep 2025 04:36:48 +0000
Message-ID: <436043.c3260599308@nixpkgs.nixlore.dev>
In-Reply-To: <436043@nixpkgs.nixlore.dev>
References: <436043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436043#issuecomment-3260599308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436043`
Commit: `4411c74216fb9f770220aee41b68ae01cf23df81`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 10 packages failed to build:

- instawow
- instawow.dist
- python312Packages.aiohttp-client-cache
- python312Packages.aiohttp-client-cache.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist

  :white_check_mark: 89 packages built:

- netbox (netbox_4_3)
- pacu
- pacu.dist
- python312Packages.aioboto3
- python312Packages.aioboto3.dist
- python312Packages.chalice
- python312Packages.chalice.dist
- python312Packages.karton-asciimagic
- python312Packages.karton-asciimagic.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-classifier
- python312Packages.karton-classifier.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.karton-core
- python312Packages.karton-core.dist
- python312Packages.karton-dashboard
- python312Packages.karton-dashboard.dist
- python312Packages.karton-mwdb-reporter
- python312Packages.karton-mwdb-reporter.dist
- python312Packages.karton-yaramatcher
- python312Packages.karton-yaramatcher.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.chalice
- python313Packages.chalice.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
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
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist

---

Error logs: `aarch64-linux`

python312Packages.aiohttp-client-cache
<pre>async def functions are not natively supported.
You need to install a suitable plugin for your async framework, for example:
  - anyio
  - pytest-asyncio
  - pytest-tornasync
  - pytest-trio
  - pytest-twisted
___________________________ test_json__empty_content ___________________________
async def functions are not natively supported.
You need to install a suitable plugin for your async framework, for example:
  - anyio
  - pytest-asyncio
  - pytest-tornasync
  - pytest-trio
  - pytest-twisted
___________________________ test_json__null_content ____________________________
async def functions are not natively supported.
You need to install a suitable plugin for your async framework, for example:
  - anyio
  - pytest-asyncio</pre>

python312Packages.slack-bolt
<pre>FAILED tests/slack_bolt_async/context/test_async_say.py::TestAsyncSay::test_say_dict - AttributeError: &#x27;TestAsyncSay&#x27; object has no attribute &#x27;web_client&#x27;
FAILED tests/slack_bolt_async/context/test_async_say.py::TestAsyncSay::test_say_dict_channel - AttributeError: &#x27;TestAsyncSay&#x27; object has no attribute &#x27;web_client&#x27;
FAILED tests/slack_bolt_async/context/test_async_say.py::TestAsyncSay::test_say_invalid - AttributeError: &#x27;TestAsyncSay&#x27; object has no attribute &#x27;web_client&#x27;
FAILED tests/slack_bolt_async/context/test_async_say.py::TestAsyncSay::test_say_shared_dict_as_arg - AttributeError: &#x27;TestAsyncSay&#x27; object has no attribute &#x27;web_client&#x27;
FAILED tests/slack_bolt_async/middleware/authorization/test_single_team_authorization.py::TestSingleTeamAuthorization::test_success_pattern - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/middleware/authorization/test_single_team_authorization.py::TestSingleTeamAuthorization::test_success_pattern_with_bot_scopes - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/oauth/test_async_oauth_flow.py::TestAsyncOAuthFlow::test_handle_callback - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/oauth/test_async_oauth_flow.py::TestAsyncOAuthFlow::test_handle_callback_no_state_validation - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/oauth/test_async_oauth_flow.py::TestAsyncOAuthFlow::test_handle_callback_using_options - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/oauth/test_async_oauth_flow_sqlite3.py::TestAsyncOAuthFlowSQLite3::test_handle_callback - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
FAILED tests/slack_bolt_async/oauth/test_async_oauth_flow_sqlite3.py::TestAsyncOAuthFlowSQLite3::test_handle_callback_using_options - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host loca...
=== 233 failed, 480 passed, 72 deselected, 85 warnings in 351.93s (0:05:51) ====
on_error invoked (error: ConnectionRefusedError, message: [Errno 111] Connection refused)
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye
[Errno 111] Connection refused - goodbye</pre>

python313Packages.aiohttp-client-cache
<pre>FAILED test/unit/test_response.py::test_is_expired - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_is_expired__invalid - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_content_disposition - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_encoding - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_request_info - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__mixin_attributes - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__case_insensitive_multidict - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_links - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_history - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__empty_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__null_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__non_json_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__200 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__404 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_text - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_read - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_no_ops - Failed: async def functions are not natively supported.
=========== 219 failed, 123 passed, 94 skipped, 3 warnings in 1.85s ============</pre>

python313Packages.slack-bolt
<pre>  File &quot;/nix/store/pmmf8m4icr2p9q1y381yxj3qp7vgcf7b-python3.13-slack-sdk-3.36.0/lib/python3.13/site-packages/slack_sdk/web/async_internal_utils.py&quot;, line 209, in _request_with_session
    raise last_error
  File &quot;/nix/store/pmmf8m4icr2p9q1y381yxj3qp7vgcf7b-python3.13-slack-sdk-3.36.0/lib/python3.13/site-packages/slack_sdk/web/async_internal_utils.py&quot;, line 110, in _request_with_session
    async with session.request(http_verb, api_url, **req_args) as res:  # type: ignore[union-attr]
               ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4df26lsmwfxda2lkyzddkygvlms1yc9l-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/client.py&quot;, line 1488, in __aenter__
    self._resp: _RetType = await self._coro
                           ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4df26lsmwfxda2lkyzddkygvlms1yc9l-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/client.py&quot;, line 770, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4df26lsmwfxda2lkyzddkygvlms1yc9l-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/client.py&quot;, line 725, in _connect_and_send_request
    conn = await self._connector.connect(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        req, traces=traces, timeout=real_timeout
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/4df26lsmwfxda2lkyzddkygvlms1yc9l-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/connector.py&quot;, line 642, in connect
    proto = await self._create_connection(req, trace</pre>
