From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amaranth: relax pyvcd dep
Date: Fri, 23 Oct 2026 17:41:31 +0000
Message-ID: <577811.c6371041511@nixpkgs.nixlore.dev>
In-Reply-To: <577811@nixpkgs.nixlore.dev>
References: <577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577811#issuecomment-6371041511
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577811`
Commit: `d141376ca7f4e036532ebdce9eef4207560eaaee`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- glasgow

  ✅ 13 packages built:

- python313Packages.amaranth
- python313Packages.amaranth-boards
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python313Packages.luna-usb
- python314Packages.amaranth-soc
- python314Packages.luna-soc
- python314Packages.luna-usb
- python313Packages.amaranth-soc
- python313Packages.luna-soc
- cynthion
- python313Packages.cynthion
- python314Packages.cynthion

---

glasgow
<pre> - Adding glasgow/support/endpoint.py -&gt; glasgow/support/endpoint.py
 - Adding glasgow/support/lazy.py -&gt; glasgow/support/lazy.py
 - Adding glasgow/support/logging.py -&gt; glasgow/support/logging.py
 - Adding glasgow/support/mock.py -&gt; glasgow/support/mock.py
 - Adding glasgow/support/os_network.py -&gt; glasgow/support/os_network.py
 - Adding glasgow/support/plugin.py -&gt; glasgow/support/plugin.py
 - Adding glasgow/support/progress.py -&gt; glasgow/support/progress.py
 - Adding glasgow/support/task_queue.py -&gt; glasgow/support/task_queue.py
 - Adding glasgow/support/usb/__init__.py -&gt; glasgow/support/usb/__init__.py
 - Adding glasgow/support/usb/libusb1.py -&gt; glasgow/support/usb/libusb1.py
 - Adding glasgow/support/usb/webusb.py -&gt; glasgow/support/usb/webusb.py
 - Adding glasgow-0.1.dev0+gc424688.dist-info/RECORD -&gt; glasgow-0.1.dev0+gc424688.dist-info/RECORD
Successfully built glasgow-0.1.dev0+gc424688-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for glasgow-0.1.dev0+gc424688-py3-none-any.whl
  - pyvcd&lt;0.5,&gt;=0.4.1 not satisfied by version 0.5.0</pre>
