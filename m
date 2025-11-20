From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-socks: 0.10.1 -> 0.10.2
Date: Thu, 20 Nov 2025 00:25:46 +0000
Message-ID: <461883.c3555194573@nixpkgs.nixlore.dev>
In-Reply-To: <461883@nixpkgs.nixlore.dev>
References: <461883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461883#issuecomment-3555194573
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461883`
Commit: `d89736131087f28e4642d596d7d17e6ba6664d73`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- blockstream-electrs
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 4 packages failed to build:

- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 47 packages built:

- home-assistant-component-tests.matrix
- lacus
- lacus.dist
- maigret
- maigret.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.aiogram
- python312Packages.aiogram.dist
- python312Packages.aiohttp-socks
- python312Packages.aiohttp-socks.dist
- python312Packages.electrum-aionostr
- python312Packages.electrum-aionostr.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.aiogram
- python313Packages.aiogram.dist
- python313Packages.aiohttp-socks
- python313Packages.aiohttp-socks.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.matrix-nio
- python313Packages.matrix-nio.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

---

Error logs: `x86_64-linux`

python312Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/svgfigure.py&#x27;
adding &#x27;svgdigitizer/svgplot.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.13.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.13.0-py3-none-any.whl
  - pillow&lt;12,&gt;=9 not satisfied by version 12.0.0</pre>
