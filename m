From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systemd-python: rename from systemd
Date: Sun, 09 Nov 2025 22:04:13 +0000
Message-ID: <460153.c3508877987@nixpkgs.nixlore.dev>
In-Reply-To: <460153@nixpkgs.nixlore.dev>
References: <460153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460153#issuecomment-3508877987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460153`
Commit: `2e8b033772d53b450c381e5f2ae0febc2cd61431`

---
### `x86_64-linux`

  :x: 37 packages failed to build:

- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- swh

  :white_check_mark: 43 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- fail2ban
- fail2ban.dist
- fail2ban.man
- journalwatch
- journalwatch.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- onboard
- onboard.dist
- openvpn3
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pykms
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.python-openzwave
- python312Packages.python-openzwave.dist
- python312Packages.systemd-python
- python312Packages.systemd-python.dist
- python313Packages.python-openzwave
- python313Packages.python-openzwave.dist
- python313Packages.systemd-python
- python313Packages.systemd-python.dist

---

Error logs: `x86_64-linux`

python312Packages.swh-core
<pre>adding &#x27;swh/core/tests/fixture/__init__.py&#x27;
adding &#x27;swh/core/tests/fixture/conftest.py&#x27;
adding &#x27;swh/core/tests/fixture/test_pytest_plugin.py&#x27;
adding &#x27;swh/core/tests/fixture/data/https_example.com/file.json&#x27;
adding &#x27;swh_core-4.5.2.dist-info/licenses/AUTHORS&#x27;
adding &#x27;swh_core-4.5.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;swh_core-4.5.2.dist-info/METADATA&#x27;
adding &#x27;swh_core-4.5.2.dist-info/WHEEL&#x27;
adding &#x27;swh_core-4.5.2.dist-info/entry_points.txt&#x27;
adding &#x27;swh_core-4.5.2.dist-info/top_level.txt&#x27;
adding &#x27;swh_core-4.5.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built swh_core-4.5.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swh_core-4.5.2-py3-none-any.whl
  - click!=8.2.1 not satisfied by version 8.2.1</pre>
