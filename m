From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytenable: 1.8.4 -> 1.9.0
Date: Thu, 20 Nov 2025 13:27:18 +0000
Message-ID: <463246.c3558061693@nixpkgs.nixlore.dev>
In-Reply-To: <463246@nixpkgs.nixlore.dev>
References: <463246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463246#issuecomment-3558061693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463246`
Commit: `4955f7f43f93fa4dd1ba153abc0843493243f76b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 6 packages built:

- audiness
- audiness.dist
- python312Packages.pytenable
- python312Packages.pytenable.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist

---

Error logs: `x86_64-linux`

faraday-agent-dispatcher
<pre>adding 'faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/METADATA'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/WHEEL'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt'
adding 'faraday_agent_dispatcher-3.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>
