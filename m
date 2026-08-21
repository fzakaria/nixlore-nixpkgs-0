From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcode: modernize
Date: Fri, 21 Aug 2026 08:27:33 +0000
Message-ID: <554588.c5367418149@nixpkgs.nixlore.dev>
In-Reply-To: <554588@nixpkgs.nixlore.dev>
References: <554588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554588#issuecomment-5367418149
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554588`
Commit: `c6193f2bed0cea894f9d34b3a32e05291d98622b`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- electron-cash
- electrum-grs
- electrum-ltc
- netbox_4_4

  :x: 34 packages failed to build:

- bambuddy
- electrum
- git-credential-email
- git-protonmail
- lyto
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- pacu
- python313Packages.borb
- python313Packages.gdsfactory
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.borb
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- sasview
- social-engineer-toolkit

  :white_check_mark: 97 packages built:

- arubaotp-seed-extractor
- bili-live-tool
- blocksat-cli
- btcli
- buildbot (buildbotPackages.buildbot)
- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-worker (buildbotPackages.buildbot-worker)
- fdroidserver
- froide-govplan
- gigalixir
- git-credential-aol
- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- lxmf
- magic-wormhole
- nomadnet
- ocrmypdf
- onionshare
- open-webui
- paperless-asn-qr-codes
- paperless-ngx
- pdfding
- pgadmin4
- pgadmin4-desktopmode
- posteid-seed-extractor
- powerdns-admin
- pyhanko-cli
- python313Packages.autobahn
- python313Packages.bittensor
- python313Packages.blocksat-cli
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-mfa3
- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-structlog
- python313Packages.django-two-factor-auth
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.flask-security
- python313Packages.fpdf2
- python313Packages.lxmf
- python313Packages.lxst
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.magic-wormhole-transit-relay
- python313Packages.nomadnet
- python313Packages.ocrmypdf
- python313Packages.pyhanko
- python313Packages.python-escpos
- python313Packages.qcodes-contrib-drivers
- python313Packages.qrcode
- python313Packages.qrcode-terminal
- python313Packages.reportlab-qrcode
- python313Packages.xhtml2pdf
- python314Packages.autobahn
- python314Packages.bittensor
- python314Packages.blocksat-cli
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-mfa3
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-structlog
- python314Packages.django-two-factor-auth
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.fpdf2
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-transit-relay
- python314Packages.nomadnet
- python314Packages.ocrmypdf
- python314Packages.pyhanko
- python314Packages.python-escpos
- python314Packages.qcodes-contrib-drivers
- python314Packages.qrcode
- python314Packages.qrcode-terminal
- python314Packages.reportlab-qrcode
- python314Packages.xhtml2pdf
- qr-backup
- reticulated
- rns
- sideband
- tandoor-recipes

---

Error logs: `aarch64-darwin`

pacu
<pre>wrapping `/nix/store/x211c94bn7qyx8cldlww7vixshp5s2rb-pacu-1.7.0/bin/pacu&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pacu
Traceback (most recent call last):
  File &quot;/nix/store/x211c94bn7qyx8cldlww7vixshp5s2rb-pacu-1.7.0/lib/python3.14/site-packages/pacu/main.py&quot;, line 36, in &lt;module&gt;
    from pacu.core.models import AWSKey, PacuSession, migrations
&lt;class &#x27;ModuleNotFoundError&#x27;&gt;: No module named &#x27;pacu.core.models&#x27;

Refer to https://github.com/RhinoSecurityLabs/pacu/wiki/Installation</pre>

python313Packages.borb
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2ah3rn3cglws70j3npykjm7jrsfw7h98-source
source root is source</pre>

python313Packages.strawberry-graphql
<pre>                    stderr=b&#x27;&#x27;.join(stderr_seq) if stderr_seq else None)
E           subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/8gg2n5r87vsyy8d78n3s90a9r929c14v-python3-3.13.15/bin/python3.13&#x27;, &#x27;-c&#x27;, &quot;import runpy; runpy.run_path(&#x27;/nix/var/nix/builds/nix-79006-3255412366/tmp0xw4n2nd.py&#x27;)&quot;]&#x27; timed out after 5 seconds

/nix/store/8gg2n5r87vsyy8d78n3s90a9r929c14v-python3-3.13.15/lib/python3.13/subprocess.py:1269: TimeoutExpired
=============================== warnings summary ===============================
../../../../../store/lbgihj2bcw9dpk2skp79qn3882pzxacf-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/lbgihj2bcw9dpk2skp79qn3882pzxacf-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/types/test_annotation.py::test_annotation_hash, argvalues type: combinations_with_replacement
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

tests/http/clients/asgi.py:12
  /nix/var/nix/builds/nix-79006-3255412366/source/tests/http/clients/asgi.py:12: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient, WebSocketTestSession

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/schema_codegen/test_order.py::test_forward_reference_in_field_annotation - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/8gg2n5r87vsyy8d78n3s90a9r9...
= 1 failed, 2099 passed, 144 skipped, 6 xfailed, 4 xpassed, 2 warnings in 213.28s (0:03:33) =</pre>

python314Packages.borb
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2ah3rn3cglws70j3npykjm7jrsfw7h98-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/pdf_tests/visitor_tests/test_write_twice.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }</pre>

python314Packages.strawberry-graphql
<pre>    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

tests/http/clients/asgi.py:12
  /nix/var/nix/builds/nix-79006-3255412409/source/tests/http/clients/asgi.py:12: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient, WebSocketTestSession

tests/test/test_client.py: 2 warnings
tests/websockets/test_graphql_ws.py: 36 warnings
tests/websockets/test_websockets.py: 7 warnings
  /nix/store/f9a39812vag93jjk6fkv656k9izdfd4i-python3.14-aiohttp-3.14.3/lib/python3.14/site-packages/aiohttp/web_urldispatcher.py:192: DeprecationWarning: Bare functions are deprecated, use async ones
    warnings.warn(

tests/types/test_execution.py::test_error_when_accessing_operation_type_before_parsing
  /nix/var/nix/builds/nix-79006-3255412409/source/strawberry/extensions/context.py:87: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if iscoroutinefunction(func):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/schema_codegen/test_order.py::test_forward_reference_in_field_annotation - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/kmq6qdcg0yq6r4awf02dgq003n...
= 1 failed, 2098 passed, 145 skipped, 6 xfailed, 4 xpassed, 48 warnings in 598.14s (0:09:58) =</pre>

social-engineer-toolkit
<pre>Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s6x82q43fl98lfhys9s4kx0kmiq9g6kw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/src/wireless/wifiattack.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation social-engineer-toolkit-8.0.3: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;setoolkit&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot open &#x27;src/powershell/shellcode_injection.powershell&#x27; for reading: Operation not permitted</pre>
