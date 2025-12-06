From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colorful: 0.5.7 -> 0.5.8
Date: Sat, 06 Dec 2025 20:41:23 +0000
Message-ID: <457711.c3621095927@nixpkgs.nixlore.dev>
In-Reply-To: <457711@nixpkgs.nixlore.dev>
References: <457711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457711#issuecomment-3621095927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457711`
Commit: `c2216c7621002b92758ccd7f3410529c44f9a2f9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 54 packages built:

- cassandra (cassandra_4)
- gvm-tools (python313Packages.gvm-tools)
- gvm-tools.dist (python313Packages.gvm-tools.dist)
- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python312Packages.colorful
- python312Packages.colorful.dist
- python312Packages.gremlinpython
- python312Packages.gremlinpython.dist
- python312Packages.gvm-tools
- python312Packages.gvm-tools.dist
- python312Packages.pontos
- python312Packages.pontos.dist
- python312Packages.python-gvm
- python312Packages.python-gvm.dist
- python312Packages.radish-bdd
- python312Packages.radish-bdd.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python313Packages.awswrangler
- python313Packages.awswrangler.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
- python313Packages.colorful
- python313Packages.colorful.dist
- python313Packages.gremlinpython
- python313Packages.gremlinpython.dist
- python313Packages.pontos
- python313Packages.pontos.dist
- python313Packages.python-gvm
- python313Packages.python-gvm.dist
- python313Packages.radish-bdd
- python313Packages.radish-bdd.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh
- terraform-compliance
- terraform-compliance.dist
- troubadix
- troubadix.dist

---

Error logs: `x86_64-linux`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher/utils/url_utils.py&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>
