From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caio: 0.9.22 -> 0.9.25 (python 3.14 support)
Date: Wed, 14 Jan 2026 23:07:03 +0000
Message-ID: <478233.c3752117138@nixpkgs.nixlore.dev>
In-Reply-To: <478233@nixpkgs.nixlore.dev>
References: <478233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478233#issuecomment-3752117138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478233`
Commit: `149da6f10be6edca10415b824f56de956ff70033`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 27 packages built:

- home-assistant-component-tests.velbus
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.aiofile
- python314Packages.aiofile.dist
- python314Packages.caio
- python314Packages.caio.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.nonbloat-db
- python314Packages.nonbloat-db.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- home-assistant-component-tests.velbus
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.aiofile
- python314Packages.aiofile.dist
- python314Packages.caio
- python314Packages.caio.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.nonbloat-db
- python314Packages.nonbloat-db.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist

  :white_check_mark: 14 packages built:

- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.aiofile
- python314Packages.aiofile.dist
- python314Packages.caio
- python314Packages.caio.dist
- python314Packages.nonbloat-db
- python314Packages.nonbloat-db.dist

---
### `aarch64-darwin`

  :white_check_mark: 24 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.aiofile
- python314Packages.aiofile.dist
- python314Packages.caio
- python314Packages.caio.dist
- python314Packages.nonbloat-db
- python314Packages.nonbloat-db.dist

---

Error logs: `x86_64-linux`

python313Packages.fastmcp
<pre>INTERNALERROR&gt;   File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/terminal.py&quot;, line 679, in pytest_runtest_logreport
INTERNALERROR&gt;     self.flush()
INTERNALERROR&gt;     ~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/terminal.py&quot;, line 512, in flush
INTERNALERROR&gt;     self._tw.flush()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/_io/terminalwriter.py&quot;, line 184, in flush
INTERNALERROR&gt;     self._file.flush()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/y460vmj94jm37dhdy0f02b8iz3vjhg3f-python3.13-pytest-timeout-2.4.0/lib/python3.13/site-packages/pytest_timeout.py&quot;, line 317, in handler
INTERNALERROR&gt;     timeout_sigalrm(item, settings)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/y460vmj94jm37dhdy0f02b8iz3vjhg3f-python3.13-pytest-timeout-2.4.0/lib/python3.13/site-packages/pytest_timeout.py&quot;, line 502, in timeout_sigalrm
INTERNALERROR&gt;     pytest.fail(PYTEST_FAILURE_MESSAGE % settings.timeout)
INTERNALERROR&gt;     ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/outcomes.py&quot;, line 177, in fail
INTERNALERROR&gt;     raise Failed(msg=reason, pytrace=pytrace)
INTERNALERROR&gt; Failed: Timeout (&gt;30.0s) from pytest-timeout.

= 2482 passed, 60 deselected, 13 xfailed, 1 xpassed, 8 warnings in 176.04s (0:02:56) =</pre>
