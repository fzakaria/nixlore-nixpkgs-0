From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aiocoap: 0.4.14 -> 0.4.15
Date: Sat, 04 Oct 2025 18:11:10 +0000
Message-ID: <445425.c3368454586@nixpkgs.nixlore.dev>
In-Reply-To: <445425@nixpkgs.nixlore.dev>
References: <445425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445425#issuecomment-3368454586
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445425`
Commit: `af2ef72797a67ac9324fd60926c37a3a81a7ed66`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pytradfri
- python312Packages.pytradfri.dist
- python313Packages.pytradfri
- python313Packages.pytradfri.dist

  :white_check_mark: 17 packages built:

- expliot
- expliot.dist
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.tradfri
- home-assistant-custom-components.philips_airpurifier_coap
- python312Packages.aioairctrl
- python312Packages.aioairctrl.dist
- python312Packages.aiocoap
- python312Packages.aiocoap.dist
- python312Packages.aiohomekit
- python312Packages.aiohomekit.dist
- python313Packages.aioairctrl
- python313Packages.aioairctrl.dist
- python313Packages.aiocoap
- python313Packages.aiocoap.dist
- python313Packages.aiohomekit
- python313Packages.aiohomekit.dist

---

Error logs: `x86_64-linux`

python312Packages.pytradfri
<pre>
tests/test_gateway.py::test_gateway_info
  /build/source/tests/test_gateway.py:63: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    assert gateway_info.current_time == datetime.utcfromtimestamp(1509788799)

tests/test_gateway.py::test_gateway_info
  /build/source/pytradfri/gateway.py:317: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(self.raw.first_setup)

tests/test_gateway.py::test_gateway_info
  /build/source/tests/test_gateway.py:65: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    assert gateway_info.first_setup == datetime.utcfromtimestamp(1509474847)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/api/test_aiocoap_api.py::test_request_returns_single - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_request_returns_list - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_context_shutdown_request - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_shutdown_after_reset_protocol_error - Failed: async def functions are not natively supported.
================== 4 failed, 168 passed, 8 warnings in 0.23s ===================</pre>

python313Packages.pytradfri
<pre>
tests/test_gateway.py::test_gateway_info
  /build/source/tests/test_gateway.py:63: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    assert gateway_info.current_time == datetime.utcfromtimestamp(1509788799)

tests/test_gateway.py::test_gateway_info
  /build/source/pytradfri/gateway.py:317: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(self.raw.first_setup)

tests/test_gateway.py::test_gateway_info
  /build/source/tests/test_gateway.py:65: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    assert gateway_info.first_setup == datetime.utcfromtimestamp(1509474847)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/api/test_aiocoap_api.py::test_request_returns_single - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_request_returns_list - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_context_shutdown_request - Failed: async def functions are not natively supported.
FAILED tests/api/test_aiocoap_api.py::test_shutdown_after_reset_protocol_error - Failed: async def functions are not natively supported.
================== 4 failed, 168 passed, 8 warnings in 0.22s ===================</pre>
