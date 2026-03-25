From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlsec: cleanup, skip failing test on `x86_64-darwin`
Date: Wed, 25 Mar 2026 00:40:46 +0000
Message-ID: <503195.c4122367220@nixpkgs.nixlore.dev>
In-Reply-To: <503195@nixpkgs.nixlore.dev>
References: <503195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503195#issuecomment-4122367220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503195`
Commit: `51cc9dd5b7964425f821ae7c32a8f8bfd1c8c248`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 12 packages failed to build:

- pdfding
- pdfding.dist
- python313Packages.simple-salesforce
- python313Packages.simple-salesforce.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.simple-salesforce
- python314Packages.simple-salesforce.dist

  :white_check_mark: 144 packages built:

- authentik
- certbot-full
- frigate
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- netbox (netbox_4_5)
- odoo18
- odoo18.dist
- odoo19
- odoo19.dist
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- powerdns-admin
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-ovh.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.djoser
- python313Packages.djoser.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.noaa-coops
- python313Packages.noaa-coops.dist
- python313Packages.onvif-zeep
- python313Packages.onvif-zeep-async
- python313Packages.onvif-zeep-async.dist
- python313Packages.onvif-zeep.dist
- python313Packages.python3-saml
- python313Packages.python3-saml.dist
- python313Packages.social-auth-app-django
- python313Packages.social-auth-app-django.dist
- python313Packages.social-auth-core
- python313Packages.social-auth-core.dist
- python313Packages.softlayer
- python313Packages.softlayer.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python313Packages.total-connect-client
- python313Packages.total-connect-client.dist
- python313Packages.xmlsec
- python313Packages.xmlsec.dist
- python313Packages.zeep
- python313Packages.zeep.dist
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-ovh.dist
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
- python314Packages.django-allauth
- python314Packages.django-allauth.dist
- python314Packages.djoser
- python314Packages.djoser.dist
- python314Packages.dns-lexicon
- python314Packages.dns-lexicon.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.noaa-coops
- python314Packages.noaa-coops.dist
- python314Packages.onvif-zeep
- python314Packages.onvif-zeep-async
- python314Packages.onvif-zeep-async.dist
- python314Packages.onvif-zeep.dist
- python314Packages.python3-saml
- python314Packages.python3-saml.dist
- python314Packages.social-auth-app-django
- python314Packages.social-auth-app-django.dist
- python314Packages.social-auth-core
- python314Packages.social-auth-core.dist
- python314Packages.softlayer
- python314Packages.softlayer.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist
- python314Packages.total-connect-client
- python314Packages.total-connect-client.dist
- python314Packages.xmlsec
- python314Packages.xmlsec.dist
- python314Packages.zeep
- python314Packages.zeep.dist
- tandoor-recipes
- tests.home-assistant-component-tests.onvif
- tests.home-assistant-component-tests.totalconnect
- umap
- umap.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

pdfding
<pre>mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.br&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.br&#x27; are the same file
Successfully removed hash from pdfjs files
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pdfding-1.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdfding-1.4.1...OK
Repacking wheel as ./pdfding-1.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdfding-1.4.1-py3-none-any.whl
  - markdown==3.10 not satisfied by version 3.10.2</pre>

python313Packages.simple-salesforce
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
Check whether the following modules can be imported: simple_salesforce
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=simple_salesforce --cov-report=term-missing --cov-report=xml --cov-fail-under=62
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/ivzv5kgz7bkj5jl6w51lf2l0bnv6w8gk-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/8fs1wiwbc9m7q5j2b7wziwxzm4zr68mj-python3.14-netbox-plugin-prometheus-sd-1.2.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-qrcode
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/6vzwb7kignqyzc6i4im8y569rsma73ri-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/4c4ai7rvjcgfs5b6b351lpxg0g46yr7d-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.simple-salesforce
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
Check whether the following modules can be imported: simple_salesforce
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --cov=simple_salesforce --cov-report=term-missing --cov-report=xml --cov-fail-under=62
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>
