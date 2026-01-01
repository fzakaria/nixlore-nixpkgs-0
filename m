From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.librehardwaremonitor-api: 1.5.0 -> 1.7.2
Date: Thu, 01 Jan 2026 21:57:05 +0000
Message-ID: <475895.c3704146723@nixpkgs.nixlore.dev>
In-Reply-To: <475895@nixpkgs.nixlore.dev>
References: <475895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475895#issuecomment-3704146723
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475895`
Commit: `ce7c4ea11af0f896811201fb274c83bdad9ccd56`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.libre_hardware_monitor

  :white_check_mark: 4 packages built:

- python313Packages.librehardwaremonitor-api
- python313Packages.librehardwaremonitor-api.dist
- python314Packages.librehardwaremonitor-api
- python314Packages.librehardwaremonitor-api.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.libre_hardware_monitor
<pre>                    DeviceId(&quot;generic-memory&quot;): DeviceName(&quot;Generic Memory&quot;),
                }
            ),
            sensor_data=mock_lhm_client.get_data.return_value.sensor_data,
        )
E       TypeError: LibreHardwareMonitorData.__init__() missing 1 required positional argument: &#x27;computer_name&#x27;

caplog     = &lt;_pytest.logging.LogCaptureFixture object at 0x7fffe84a5e80&gt;
hass       = &lt;HomeAssistant RUNNING&gt;
mock_config_entry = &lt;ConfigEntry entry_id=test_entry_id version=2 domain=libre_hardware_monitor title=192.168.0.20:8085 state=ConfigEntryState.NOT_LOADED unique_id=None&gt;
mock_lhm_client = &lt;NonCallableMagicMock name=&#x27;LibreHardwareMonitorClient()&#x27; spec=&#x27;LibreHardwareMonitorClient&#x27; id=&#x27;140737090574656&#x27;&gt;

tests/components/libre_hardware_monitor/test_sensor.py:232: TypeError
--------------------------- snapshot report summary ----------------------------
52 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/libre_hardware_monitor/test_sensor.py::test_orphaned_devices_are_removed_if_not_present_after_update - TypeError: LibreHardwareMonitorData.__init__() missing 1 required positiona...
FAILED tests/components/libre_hardware_monitor/test_sensor.py::test_orphaned_devices_are_removed_if_not_present_during_startup - TypeError: LibreHardwareMonitorData.__init__() missing 1 required positiona...
FAILED tests/components/libre_hardware_monitor/test_sensor.py::test_integration_does_not_log_new_devices_on_first_refresh - TypeError: LibreHardwareMonitorData.__init__() missing 1 required positiona...
========================= 3 failed, 9 passed in 1.23s ==========================</pre>
