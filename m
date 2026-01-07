From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioamazondevices: 11.0.2 -> 11.1.1
Date: Wed, 07 Jan 2026 12:46:11 +0000
Message-ID: <477725.c3718701442@nixpkgs.nixlore.dev>
In-Reply-To: <477725@nixpkgs.nixlore.dev>
References: <477725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477725#issuecomment-3718701442
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477725`
Commit: `1b551f9ae9686f05df13ed168574e0480835d517`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.alexa_devices

  :white_check_mark: 4 packages built:

- python313Packages.aioamazondevices
- python313Packages.aioamazondevices.dist
- python314Packages.aioamazondevices
- python314Packages.aioamazondevices.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.alexa_devices
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/alexa_devices --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/alexa_devices/conftest.py&#x27;.
tests/components/alexa_devices/conftest.py:17: in &lt;module&gt;
    from .const import TEST_DEVICE_1, TEST_DEVICE_1_SN, TEST_PASSWORD, TEST_USERNAME
tests/components/alexa_devices/const.py:18: in &lt;module&gt;
    TEST_DEVICE_1 = AmazonDevice(
E   TypeError: AmazonDevice.__init__() missing 1 required positional argument: &#x27;notifications_supported&#x27;</pre>
