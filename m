From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.axis: 71 -> 72
Date: Tue, 26 May 2026 10:23:30 +0000
Message-ID: <524395.c4543353096@nixpkgs.nixlore.dev>
In-Reply-To: <524395@nixpkgs.nixlore.dev>
References: <524395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524395#issuecomment-4543353096
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524395`
Commit: `5ec5f89456e2dfa23cdeb240fd7fddbd6ab94641`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.axis

  :white_check_mark: 1 package built:

- python314Packages.axis

---

tests.home-assistant-components.axis
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/axis --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/axis/conftest.py&#x27;.
tests/components/axis/conftest.py:16: in &lt;module&gt;
    from homeassistant.components.axis.const import DOMAIN
homeassistant/components/axis/__init__.py:12: in &lt;module&gt;
    from .hub import AxisHub, get_axis_api
homeassistant/components/axis/hub/__init__.py:4: in &lt;module&gt;
    from .hub import AxisHub
homeassistant/components/axis/hub/hub.py:17: in &lt;module&gt;
    from .event_source import AxisEventSource
homeassistant/components/axis/hub/event_source.py:7: in &lt;module&gt;
    from axis.interfaces.mqtt import mqtt_json_to_event
E   ImportError: cannot import name &#x27;mqtt_json_to_event&#x27; from &#x27;axis.interfaces.mqtt&#x27; (/nix/store/jg1m9r3k3sfn9mfpq548xb8hparff7q3-python3.14-axis-72/lib/python3.14/site-packages/axis/interfaces/mqtt.py)</pre>
