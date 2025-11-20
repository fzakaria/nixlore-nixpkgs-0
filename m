From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.4.6 -> 2.4.7
Date: Thu, 20 Nov 2025 08:11:44 +0000
Message-ID: <461932.c3556483065@nixpkgs.nixlore.dev>
In-Reply-To: <461932@nixpkgs.nixlore.dev>
References: <461932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461932#issuecomment-3556483065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461932`
Commit: `10de6e5ef8877c18ca4714622a9ba38e30f234c6`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- opshin
- opshin.dist

  :x: 14 packages failed to build:

- home-assistant-component-tests.homeassistant_connect_zbt2
- home-assistant-component-tests.homeassistant_hardware
- home-assistant-component-tests.homeassistant_sky_connect
- home-assistant-component-tests.homeassistant_yellow
- home-assistant-component-tests.otbr
- home-assistant-component-tests.zha
- python312Packages.universal-silabs-flasher
- python312Packages.universal-silabs-flasher.dist
- python313Packages.zha
- python313Packages.zha.dist
- python313Packages.zigpy-deconz
- python313Packages.zigpy-deconz.dist
- zigpy-cli
- zigpy-cli.dist

  :white_check_mark: 121 packages built:

- cgt-calc
- cgt-calc.dist
- home-assistant-component-tests.hassio
- home-assistant-component-tests.homeassistant_green
- home-assistant-custom-components.xiaomi_gateway3
- markdown-anki-decks
- markdown-anki-decks.dist
- octoprint
- octoprint.dist
- python312Packages.bellows
- python312Packages.bellows.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.compressed-tensors
- python312Packages.compressed-tensors.dist
- python312Packages.conda
- python312Packages.conda.dist
- python312Packages.einx
- python312Packages.einx.dist
- python312Packages.frozendict
- python312Packages.frozendict.dist
- python312Packages.genanki
- python312Packages.genanki.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.x-transformers
- python312Packages.x-transformers.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- python312Packages.zha
- python312Packages.zha-quirks
- python312Packages.zha-quirks.dist
- python312Packages.zha.dist
- python312Packages.zigpy
- python312Packages.zigpy-cc
- python312Packages.zigpy-cc.dist
- python312Packages.zigpy-deconz
- python312Packages.zigpy-deconz.dist
- python312Packages.zigpy-xbee
- python312Packages.zigpy-xbee.dist
- python312Packages.zigpy-zboss
- python312Packages.zigpy-zboss.dist
- python312Packages.zigpy-zigate
- python312Packages.zigpy-zigate.dist
- python312Packages.zigpy-znp
- python312Packages.zigpy-znp.dist
- python312Packages.zigpy.dist
- python313Packages.bellows
- python313Packages.bellows.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.conda
- python313Packages.conda.dist
- python313Packages.einx
- python313Packages.einx.dist
- python313Packages.frozendict
- python313Packages.frozendict.dist
- python313Packages.genanki
- python313Packages.genanki.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.yfinance
- python313Packages.yfinance.dist
- python313Packages.zha-quirks
- python313Packages.zha-quirks.dist
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-cc.dist
- python313Packages.zigpy-xbee
- python313Packages.zigpy-xbee.dist
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zboss.dist
- python313Packages.zigpy-zigate
- python313Packages.zigpy-zigate.dist
- python313Packages.zigpy-znp
- python313Packages.zigpy-znp.dist
- python313Packages.zigpy.dist

---

Error logs: `x86_64-linux`

python312Packages.universal-silabs-flasher
<pre>2025-11-20 07:17:41.811 DEBUG Conversation received: b&#x27;\x01N\xb1\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xf6\x08\x08\xf6\x8b\x00\x00\x00{&quot;baudrate&quot;: 115200, &quot;ezsp_version&quot;: &quot;7.4.4.0&quot;, \nn&#x27;
2025-11-20 07:17:41.812 DEBUG Writing to GeckoBootloaderProtocol: b&#x27;\x06&#x27;
2025-11-20 07:17:41.822 DEBUG Firmware upload progress: 99.95%
2025-11-20 07:17:41.822 DEBUG Sending chunk 1870
2025-11-20 07:17:41.824 DEBUG Sending data b&#x27;\x01O\xb0&quot;fw_type&quot;: &quot;zigbee_ncp&quot;, &quot;fw_variant&quot;: null, &quot;metadata_version&quot;: 2, &quot;sdk_version&quot;: &quot;4.4.4&quot;}\xfc\x04\x04\xfc\x04\x00\x00\x00\xce\xae\xc9R\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xb7\x0b&#x27;
2025-11-20 07:17:41.824 DEBUG Writing to Conversation: b&#x27;\x01O\xb0&quot;fw_type&quot;: &quot;zigbee_ncp&quot;, &quot;fw_variant&quot;: null, &quot;metadata_version&quot;: 2, &quot;sdk_version&quot;: &quot;4.4.4&quot;}\xfc\x04\x04\xfc\x04\x00\x00\x00\xce\xae\xc9R\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xb7\x0b&#x27;
2025-11-20 07:17:41.824 DEBUG Conversation received: b&#x27;\x01O\xb0&quot;fw_type&quot;: &quot;zigbee_ncp&quot;, &quot;fw_variant&quot;: null, &quot;metadata_version&quot;: 2, &quot;sdk_version&quot;: &quot;4.4.4&quot;}\xfc\x04\x04\xfc\x04\x00\x00\x00\xce\xae\xc9R\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\xb7\x0b&#x27;
2025-11-20 07:17:41.832 DEBUG Writing to GeckoBootloaderProtocol: b&#x27;\x06&#x27;
2025-11-20 07:17:41.832 DEBUG Firmware upload progress: 100.00%
2025-11-20 07:17:41.832 DEBUG Sending EOT
2025-11-20 07:17:41.832 DEBUG Sending data b&#x27;\x04&#x27;
2025-11-20 07:17:41.833 DEBUG Writing to Conversation: b&#x27;\x04&#x27;
2025-11-20 07:17:41.833 DEBUG Conversation received: b&#x27;\x04&#x27;
2025-11-20 07:17:41.833 DEBUG Writing to GeckoBootloaderProtocol: b&#x27;\x06&#x27;
2025-11-20 07:17:41.833 DEBUG Writing to GeckoBootloaderProtocol: b&#x27;\r\nSerial upload complete\r\n&#x27;
2025-11-20 07:17:41.833 DEBUG Parsing State.WAITING_UPLOAD_DONE: bytearray(b&#x27;\r\nSerial upload complete\r\n&#x27;)
2025-11-20 07:17:41.833 DEBUG Upload status: complete
=========================== short test summary info ============================
FAILED tests/test_gecko_bootloader_xmodem.py::test_xmodem_happy_path - Failed: Timeout (&gt;20.0s) from pytest-timeout.
=================== 1 failed, 86 passed in 60.12s (0:01:00) ====================</pre>

python313Packages.zigpy-deconz
<pre>                &quot;Network formation refused: there is likely too much RF interference.&quot;
                &quot; Make sure your coordinator is on a USB 2.0 extension cable and&quot;
                &quot; away from any sources of interference, like USB 3.0 ports, SSDs,&quot;
                &quot; 2.4GHz routers, motherboards, etc.&quot;
            )
E           zigpy.exceptions.FormationFailure: Network formation refused: there is likely too much RF interference. Make sure your coordinator is on a USB 2.0 extension cable and away from any sources of interference, like USB 3.0 ports, SSDs, 2.4GHz routers, motherboards, etc.

zigpy_deconz/zigbee/application.py:174: FormationFailure
=============================== warnings summary ===============================
tests/test_api.py::test_add_neighbour_conbee3_success
tests/test_api.py::test_add_neighbour_conbee3_failure
  /build/source/zigpy_deconz/api.py:584: RuntimeWarning: coroutine &#x27;AsyncMockMixin._execute_mock_call&#x27; was never awaited
    self._uart.send(command.replace(seq=seq).serialize())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_application.py::test_change_network_state - zigpy.exceptions.FormationFailure: Network formation refused: there is like...
================== 1 failed, 138 passed, 2 warnings in 21.73s ==================</pre>
