From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amaranth: 0.5.8 -> 0.5.9
Date: Thu, 16 Jul 2026 14:42:06 +0000
Message-ID: <542573.c4993204089@nixpkgs.nixlore.dev>
In-Reply-To: <542573@nixpkgs.nixlore.dev>
References: <542573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542573#issuecomment-4993204089
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542573 --extra-nixpkgs-config '{  }'`
Commit: `f6cf38182b0ec42e5e319081094b0b35ffa659c5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glasgow
- glasgow.dist

  :white_check_mark: 24 packages built:

- cynthion (python314Packages.cynthion)
- cynthion.dist (python314Packages.cynthion.dist)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.cynthion
- python313Packages.cynthion.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist

---

Error logs: `x86_64-linux`

glasgow
<pre> - Adding glasgow/support/data_logger.py -&gt; glasgow/support/data_logger.py
 - Adding glasgow/support/endpoint.py -&gt; glasgow/support/endpoint.py
 - Adding glasgow/support/lazy.py -&gt; glasgow/support/lazy.py
 - Adding glasgow/support/logging.py -&gt; glasgow/support/logging.py
 - Adding glasgow/support/mock.py -&gt; glasgow/support/mock.py
 - Adding glasgow/support/os_network.py -&gt; glasgow/support/os_network.py
 - Adding glasgow/support/plugin.py -&gt; glasgow/support/plugin.py
 - Adding glasgow/support/task_queue.py -&gt; glasgow/support/task_queue.py
 - Adding glasgow/support/usb/__init__.py -&gt; glasgow/support/usb/__init__.py
 - Adding glasgow/support/usb/libusb1.py -&gt; glasgow/support/usb/libusb1.py
 - Adding glasgow/support/usb/webusb.py -&gt; glasgow/support/usb/webusb.py
 - Adding glasgow-0.1.dev0+gccee116.dist-info/RECORD -&gt; glasgow-0.1.dev0+gccee116.dist-info/RECORD
Successfully built glasgow-0.1.dev0+gccee116-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for glasgow-0.1.dev0+gccee116-py3-none-any.whl
  - importlib-resources~=6.5.2 not satisfied by version 7.1.0</pre>
