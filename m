From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zha-quirks: 1.1.1 -> 1.2.0
Date: Thu, 30 Apr 2026 02:02:05 +0000
Message-ID: <514763.c4349174701@nixpkgs.nixlore.dev>
In-Reply-To: <514763@nixpkgs.nixlore.dev>
References: <514763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514763#issuecomment-4349174701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514763`
Commit: `435325a39b24bc0597704b8202ceda395ccdc45d`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.zha
- python313Packages.zha.dist
- python314Packages.zha
- python314Packages.zha.dist
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.otbr
- tests.home-assistant-components.zha

  :white_check_mark: 4 packages built:

- python313Packages.zha-quirks
- python313Packages.zha-quirks.dist
- python314Packages.zha-quirks
- python314Packages.zha-quirks.dist

---

Error logs: `x86_64-linux`

python313Packages.zha
<pre>adding &#x27;zha/zigbee/cluster_handlers/lighting.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/lightlink.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/manufacturerspecific.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/measurement.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/protocol.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/registries.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/security.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/smartenergy.py&#x27;
adding &#x27;zha-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;zha-1.1.2.dist-info/METADATA&#x27;
adding &#x27;zha-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;zha-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;zha-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built zha-1.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for zha-1.1.2-py3-none-any.whl</pre>

python314Packages.zha
<pre>adding &#x27;zha/zigbee/cluster_handlers/lightlink.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/manufacturerspecific.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/measurement.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/protocol.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/registries.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/security.py&#x27;
adding &#x27;zha/zigbee/cluster_handlers/smartenergy.py&#x27;
adding &#x27;zha-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;zha-1.1.2.dist-info/METADATA&#x27;
adding &#x27;zha-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;zha-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;zha-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built zha-1.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for zha-1.1.2-py3-none-any.whl
  - zha-quirks==1.1.1 not satisfied by version 1.2.0</pre>
