From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bumble: fix tests, add `__darwinAllowLocalNetworking`
Date: Mon, 08 Jun 2026 09:31:48 +0000
Message-ID: <529441.c4647343031@nixpkgs.nixlore.dev>
In-Reply-To: <529441@nixpkgs.nixlore.dev>
References: <529441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529441#issuecomment-4647343031
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529441`
Commit: [`ad63cd14a457b845ee108dae88f8e837d9241b22`](https://github.com/NixOS/nixpkgs/commit/ad63cd14a457b845ee108dae88f8e837d9241b22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad63cd14a457b845ee108dae88f8e837d9241b22..pull/529441/head))
Merge: [`beee3d19d9670df56f4e2e8c6053a9e49a36a499`](https://github.com/NixOS/nixpkgs/commit/beee3d19d9670df56f4e2e8c6053a9e49a36a499)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/27126732254

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- esphome
- python313Packages.aiohomekit
- python313Packages.smpclient
- python313Packages.yalexs-ble
- python314Packages.aiohomekit
- python314Packages.smpclient
- smpmgr

  :white_check_mark: 100 packages built:

- ble-serial (python313Packages.ble-serial)
- btrpa-scan
- idasen (python313Packages.idasen)
- meshcore-cli (python313Packages.meshcore-cli)
- python313Packages.adax-local
- python313Packages.aioacaia
- python313Packages.airthings-ble
- python313Packages.aranet4
- python313Packages.automower-ble
- python313Packages.avea
- python313Packages.bleak
- python313Packages.bleak-retry-connector
- python313Packages.bless
- python313Packages.bumble
- python313Packages.cometblue-lite
- python313Packages.eq3btsmart
- python313Packages.eufylife-ble-client
- python313Packages.eurotronic-cometblue-ha
- python313Packages.fjaraskupan
- python313Packages.gardena-bluetooth
- python313Packages.govee-led-wez
- python313Packages.hueble
- python313Packages.idasen-ha
- python313Packages.ld2410-ble
- python313Packages.led-ble
- python313Packages.lxmf
- python313Packages.lxst
- python313Packages.matter-ble-proxy
- python313Packages.medcom-ble
- python313Packages.melnor-bluetooth
- python313Packages.meshcore
- python313Packages.motionblindsble
- python313Packages.nomadnet
- python313Packages.py-dormakaba-dkey
- python313Packages.py-improv-ble-client
- python313Packages.py-opendisplay
- python313Packages.pyacaia-async
- python313Packages.pycasperglow
- python313Packages.pycycling
- python313Packages.pykulersky
- python313Packages.pylamarzocco
- python313Packages.pymicrobot
- python313Packages.pyoprf
- python313Packages.pyprobeplus
- python313Packages.pyswitchmate
- rns (python313Packages.rns)
- python313Packages.tesla-fleet-api
- python313Packages.togrill-bluetooth
- python313Packages.victron-ble
- python314Packages.adax-local
- python314Packages.aioacaia
- python314Packages.airthings-ble
- python314Packages.aranet4
- python314Packages.automower-ble
- python314Packages.avea
- python314Packages.ble-serial
- python314Packages.bleak
- python314Packages.bleak-retry-connector
- python314Packages.bless
- python314Packages.bumble
- python314Packages.cometblue-lite
- python314Packages.eq3btsmart
- python314Packages.eufylife-ble-client
- python314Packages.eurotronic-cometblue-ha
- python314Packages.fjaraskupan
- python314Packages.gardena-bluetooth
- python314Packages.govee-led-wez
- python314Packages.hueble
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.ld2410-ble
- python314Packages.led-ble
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.matter-ble-proxy
- python314Packages.medcom-ble
- python314Packages.melnor-bluetooth
- python314Packages.meshcore
- python314Packages.meshcore-cli
- python314Packages.motionblindsble
- python314Packages.nomadnet
- python314Packages.py-dormakaba-dkey
- python314Packages.py-improv-ble-client
- python314Packages.py-opendisplay
- python314Packages.pyacaia-async
- python314Packages.pycasperglow
- python314Packages.pycycling
- python314Packages.pykulersky
- python314Packages.pylamarzocco
- python314Packages.pymicrobot
- python314Packages.pyoprf
- python314Packages.pyprobeplus
- python314Packages.pyswitchmate
- python314Packages.rns
- python314Packages.tesla-fleet-api
- python314Packages.togrill-bluetooth
- python314Packages.victron-ble
- python314Packages.yalexs-ble
- sideband
- trezorctl

---

Error logs: `x86_64-darwin`

python313Packages.aiohomekit
<pre>/nix/store/03yzwai1v90djczwyx4x90f36d1h9k94-python3.13-zeroconf-0.149.16/lib/python3.13/site-packages/zeroconf/_utils/net.py:291: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
  /nix/build/nix-14615-585416604/source/tests/test_controller_ble.py:57: DeprecationWarning: Passing additional arguments for BLEDevice is deprecated and has no effect.
    return BLEDevice(**new)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_controller.py::test_remove_pairing - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_pair - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_identify - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_accessories - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_put_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_list_pairings - PermissionError: [Errno 1] Operation not permitted
================== 186 passed, 3 warnings, 7 errors in 4.26s ===================</pre>

python313Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 34.80s =============</pre>

python313Packages.yalexs-ble
<pre>Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-50&#x27; coro=&lt;operation_lock.&lt;locals&gt;._async_wrap_operation_lock() done, defined at /nix/build/nix-14615-585416643/source/src/yalexs_ble/push.py:132&gt; exception=AttributeError(&quot;&#x27;MockPushLock&#x27; object has no attribute &#x27;_async_handle_disconnected&#x27;&quot;)&gt;
Traceback (most recent call last):
  File &quot;/nix/build/nix-14615-585416643/source/src/yalexs_ble/push.py&quot;, line 182, in _async_wrap_retry_bluetooth_connection_error
    return await func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-14615-585416643/source/tests/test_push.py&quot;, line 133, in do_something
    raise TimeoutError
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;/nix/build/nix-14615-585416643/source/src/yalexs_ble/push.py&quot;, line 137, in _async_wrap_operation_lock
    return await func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-14615-585416643/source/src/yalexs_ble/push.py&quot;, line 232, in _async_wrap_retry_bluetooth_connection_error
    await self._async_handle_disconnected(err)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;MockPushLock&#x27; object has no attribute &#x27;_async_handle_disconnected&#x27;</pre>

python314Packages.aiohomekit
<pre>/nix/store/h60vxfm0x21w6v0r6li7d25xp75ng8va-python3.14-zeroconf-0.149.16/lib/python3.14/site-packages/zeroconf/_utils/net.py:291: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
  /nix/build/nix-14615-585416654/source/tests/test_controller_ble.py:57: DeprecationWarning: Passing additional arguments for BLEDevice is deprecated and has no effect.
    return BLEDevice(**new)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_controller.py::test_remove_pairing - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_pair - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_identify - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_accessories - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_put_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_list_pairings - PermissionError: [Errno 1] Operation not permitted
================== 186 passed, 3 warnings, 7 errors in 3.45s ===================</pre>

python314Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 25.62s =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- esphome
- python313Packages.aiohomekit
- python313Packages.smpclient
- python314Packages.aiohomekit
- python314Packages.smpclient
- smpmgr

  :white_check_mark: 101 packages built:

- ble-serial (python313Packages.ble-serial)
- btrpa-scan
- idasen (python313Packages.idasen)
- meshcore-cli (python313Packages.meshcore-cli)
- python313Packages.adax-local
- python313Packages.aioacaia
- python313Packages.airthings-ble
- python313Packages.aranet4
- python313Packages.automower-ble
- python313Packages.avea
- python313Packages.bleak
- python313Packages.bleak-retry-connector
- python313Packages.bless
- python313Packages.bumble
- python313Packages.cometblue-lite
- python313Packages.eq3btsmart
- python313Packages.eufylife-ble-client
- python313Packages.eurotronic-cometblue-ha
- python313Packages.fjaraskupan
- python313Packages.gardena-bluetooth
- python313Packages.govee-led-wez
- python313Packages.hueble
- python313Packages.idasen-ha
- python313Packages.ld2410-ble
- python313Packages.led-ble
- python313Packages.lxmf
- python313Packages.lxst
- python313Packages.matter-ble-proxy
- python313Packages.medcom-ble
- python313Packages.melnor-bluetooth
- python313Packages.meshcore
- python313Packages.motionblindsble
- python313Packages.nomadnet
- python313Packages.py-dormakaba-dkey
- python313Packages.py-improv-ble-client
- python313Packages.py-opendisplay
- python313Packages.pyacaia-async
- python313Packages.pycasperglow
- python313Packages.pycycling
- python313Packages.pykulersky
- python313Packages.pylamarzocco
- python313Packages.pymicrobot
- python313Packages.pyoprf
- python313Packages.pyprobeplus
- python313Packages.pyswitchmate
- rns (python313Packages.rns)
- python313Packages.tesla-fleet-api
- python313Packages.togrill-bluetooth
- python313Packages.victron-ble
- python313Packages.yalexs-ble
- python314Packages.adax-local
- python314Packages.aioacaia
- python314Packages.airthings-ble
- python314Packages.aranet4
- python314Packages.automower-ble
- python314Packages.avea
- python314Packages.ble-serial
- python314Packages.bleak
- python314Packages.bleak-retry-connector
- python314Packages.bless
- python314Packages.bumble
- python314Packages.cometblue-lite
- python314Packages.eq3btsmart
- python314Packages.eufylife-ble-client
- python314Packages.eurotronic-cometblue-ha
- python314Packages.fjaraskupan
- python314Packages.gardena-bluetooth
- python314Packages.govee-led-wez
- python314Packages.hueble
- python314Packages.idasen
- python314Packages.idasen-ha
- python314Packages.ld2410-ble
- python314Packages.led-ble
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.matter-ble-proxy
- python314Packages.medcom-ble
- python314Packages.melnor-bluetooth
- python314Packages.meshcore
- python314Packages.meshcore-cli
- python314Packages.motionblindsble
- python314Packages.nomadnet
- python314Packages.py-dormakaba-dkey
- python314Packages.py-improv-ble-client
- python314Packages.py-opendisplay
- python314Packages.pyacaia-async
- python314Packages.pycasperglow
- python314Packages.pycycling
- python314Packages.pykulersky
- python314Packages.pylamarzocco
- python314Packages.pymicrobot
- python314Packages.pyoprf
- python314Packages.pyprobeplus
- python314Packages.pyswitchmate
- python314Packages.rns
- python314Packages.tesla-fleet-api
- python314Packages.togrill-bluetooth
- python314Packages.victron-ble
- python314Packages.yalexs-ble
- sideband
- trezorctl

---

Error logs: `aarch64-darwin`

python313Packages.aiohomekit
<pre>/nix/store/zja0s9r03g9msf5ivsf4wxwli1gwzw1m-python3.13-zeroconf-0.149.16/lib/python3.13/site-packages/zeroconf/_utils/net.py:291: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
  /nix/build/nix-18554-1457369541/source/tests/test_controller_ble.py:57: DeprecationWarning: Passing additional arguments for BLEDevice is deprecated and has no effect.
    return BLEDevice(**new)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_controller.py::test_remove_pairing - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_pair - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_identify - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_accessories - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_put_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_list_pairings - PermissionError: [Errno 1] Operation not permitted
================== 186 passed, 3 warnings, 7 errors in 2.32s ===================</pre>

python313Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 7.99s ==============</pre>

python314Packages.aiohomekit
<pre>/nix/store/gzszbjxrz1g05x37qf9nzfh4hixy2qvq-python3.14-zeroconf-0.149.16/lib/python3.14/site-packages/zeroconf/_utils/net.py:291: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
tests/test_controller_ble.py::test_discovery_with_none_name
  /nix/build/nix-18554-1457369590/source/tests/test_controller_ble.py:57: DeprecationWarning: Passing additional arguments for BLEDevice is deprecated and has no effect.
    return BLEDevice(**new)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_controller.py::test_remove_pairing - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_pair - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_ip_discovery.py::test_identify - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_accessories - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_get_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_put_characteristic - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_main.py::test_list_pairings - PermissionError: [Errno 1] Operation not permitted
================== 186 passed, 3 warnings, 7 errors in 1.88s ===================</pre>

python314Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 7.09s ==============</pre>
