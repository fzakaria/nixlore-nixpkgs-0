From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.python-engineio: 4.13.5 -> 4.15.1, python3Packages.python-socketio: 5.17.0 -> 5.18.1
Date: Wed, 11 Nov 2026 10:08:45 +0000
Message-ID: <586645.c6793008287@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645#issuecomment-6793008287
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586645`
Commit: `5dbff2ae5be2147012dc446d0af3c49cbc1079de`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- appdaemon
- python313Packages.reflex
- pgadmin4
- pgadmin4-desktopmode
- sasview
- ttnn-visualizer

  ✅ 48 packages built:

- python313Packages.aioaudiobookshelf
- python313Packages.aioambient
- python313Packages.flask-socketio
- home-assistant-custom-components.sensi
- onionshare
- python313Packages.bumps
- python313Packages.pyaxencoapi
- python313Packages.python-engineio
- python313Packages.python-socketio
- gdbgui
- powerhub
- python313Packages.locust-cloud
- python313Packages.uptime-kuma-api
- btrpa-scan
- python313Packages.nicegui
- python314Packages.aioaudiobookshelf
- python313Packages.tagoio-sdk
- python314Packages.flask-socketio
- python313Packages.yalexs
- python314Packages.aioambient
- python313Packages.locust
- python314Packages.locust-cloud
- python314Packages.python-engineio
- python314Packages.python-socketio
- music-assistant
- python313Packages.nicegui-highcharts
- python314Packages.tagoio-sdk
- python314Packages.uptime-kuma-api
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.locust
- python314Packages.bumps
- python314Packages.yalexs
- changedetection-io
- python314Packages.pyaxencoapi
- python313Packages.sasmodels
- tests.home-assistant-components.ambient_station
- python314Packages.sasmodels
- tests.home-assistant-components.ambient_network
- onionshare-gui
- romm
- tests.home-assistant-components.myneomitis
- shelfmark
- python314Packages.reflex
- faraday-agent-dispatcher
- tests.home-assistant-components.august
- tests.home-assistant-components.yale
- open-webui

---

Error logs: `x86_64-linux`

appdaemon
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing pyprojectVersionPatchPhase
Changing version in pyproject.toml from &#x27;4.5.14&#x27; to &#x27;4.5.15&#x27;.
Finished executing pyprojectVersionPatchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14):
	uv_build&lt;0.13.0,&gt;=0.9.26
		wanted: &lt;0.13.0,&gt;=0.9.26
		found: 0.13.4</pre>

python313Packages.reflex
<pre>  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/units/test_var.py::test_str, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

tests/units/reflex_base/utils/pyi_generator/test_regression.py: 8 warnings
tests/units/test_app.py: 2 warnings
  /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=803) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_app.py::test_write_stateful_pages_marker_closes_descriptor_on_open_failure - Failed: DID NOT RAISE OSError
= 1 failed, 9283 passed, 106 skipped, 49 deselected, 5 xfailed, 268 warnings in 91.20s (0:01:31) =</pre>

pgadmin4
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-11 10:02:54.901 UTC [11749] LOG:  received fast shutdown request
2026-11-11 10:02:54.911 UTC [11749] LOG:  aborting any active transactions
2026-11-11 10:02:54.912 UTC [11749] LOG:  background worker &quot;logical replication launcher&quot; (PID 11758) exited with exit code 1
2026-11-11 10:02:54.912 UTC [11753] LOG:  shutting down
2026-11-11 10:02:54.917 UTC [11753] LOG:  checkpoint starting: shutdown immediate
2026-11-11 10:02:54.987 UTC [11753] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.030 s, sync=0.007 s, total=0.076 s; sync files=2, longest=0.006 s, average=0.004 s; distance=6 kB, estimate=6065 kB; lsn=0/A98FE08, redo lsn=0/A98FE08
2026-11-11 10:02:55.019 UTC [11749] LOG:  database system is shut down
 done
server stopped</pre>

pgadmin4-desktopmode
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-11 10:02:54.496 UTC [11842] LOG:  received fast shutdown request
2026-11-11 10:02:54.507 UTC [11842] LOG:  aborting any active transactions
2026-11-11 10:02:54.509 UTC [11842] LOG:  background worker &quot;logical replication launcher&quot; (PID 11851) exited with exit code 1
2026-11-11 10:02:54.509 UTC [11846] LOG:  shutting down
2026-11-11 10:02:54.514 UTC [11846] LOG:  checkpoint starting: shutdown immediate
2026-11-11 10:02:54.543 UTC [11846] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.007 s, sync=0.007 s, total=0.034 s; sync files=2, longest=0.005 s, average=0.004 s; distance=6 kB, estimate=6065 kB; lsn=0/A990CB8, redo lsn=0/A990CB8
2026-11-11 10:02:54.569 UTC [11842] LOG:  database system is shut down
 done
server stopped</pre>
