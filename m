From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: 65.15.0 -> 65.15.1
Date: Fri, 10 Apr 2026 01:34:53 +0000
Message-ID: <507973.c4219265928@nixpkgs.nixlore.dev>
In-Reply-To: <507973@nixpkgs.nixlore.dev>
References: <507973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507973#issuecomment-4219265928
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507973`
Commit: [`4c64686afa2e63ad9450414521bca04cc7b57639`](https://github.com/NixOS/nixpkgs/commit/4c64686afa2e63ad9450414521bca04cc7b57639) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c64686afa2e63ad9450414521bca04cc7b57639..pull/507973/head))
Merge: [`4aaa35b0425ec61ea6a9a9ea22b27c89e612c101`](https://github.com/NixOS/nixpkgs/commit/4aaa35b0425ec61ea6a9a9ea22b27c89e612c101)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24220602468

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 9 packages failed to build:

- authentik
- inventree
- inventree.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist

  :white_check_mark: 74 packages built:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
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
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
- python314Packages.django-allauth
- python314Packages.django-allauth.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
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
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

inventree
<pre>  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ^^^^^^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 1285, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 7.5635085105896 not less than or equal to 7.5

----------------------------------------------------------------------
Ran 408 tests in 171.101s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/sfq4l71qz8zqgd0kpk8hh678gaa47g9y-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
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
  File &quot;/nix/store/vv53rkgs9vzpfgrypxwh5vhq7a7yf1x5-python3.14-netbox-plugin-prometheus-sd-1.3.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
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
  File &quot;/nix/store/vyzwzqg2ld5gcn3lkym9vi3n0mrifcgv-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/jpd5y8q581qi1yx47h1xv1zv6lwh8z7n-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- authentik
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist

  :white_check_mark: 76 packages built:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- inventree
- inventree.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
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
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
- python314Packages.django-allauth
- python314Packages.django-allauth.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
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
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/73lnfwg5xfi3hf4dza52f060bcj0h22a-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/y3w1jxbm84z4vwy107pq41l2nq8440xi-python3.14-netbox-plugin-prometheus-sd-1.3.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-qrcode
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4wiczsv4j1iin4rqlnfhcs5fjk48hplg-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/2f7khjvglgcj92l42xxj9jnwamk0i215-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 4 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist

  :white_check_mark: 51 packages built:

- froide-govplan
- froide-govplan.dist
- glitchtip
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
- python314Packages.django-allauth
- python314Packages.django-allauth.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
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
- tandoor-recipes

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/knj0jsbgjcs03f4x4s041iqhvb7dc2m9-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/build/nix-20528-139448185/source/src/backend/impress/settings.py&quot;, line 1226, in &lt;module&gt;
    class Production(Base):
    ...&lt;95 lines&gt;...
        }
  File &quot;/nix/build/nix-20528-139448185/source/src/backend/impress/settings.py&quot;, line 1241, in Production
    gethostbyname(gethostname() + &#x27;.local&#x27;),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/didfxca32g4k93g5jjihbryhhb4g2nhy-python3.14-netbox-plugin-prometheus-sd-1.3.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/0nck10z3drc5zpdg7h7brazd5ax2777g-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/0nck10z3drc5zpdg7h7brazd5ax2777g-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/0nck10z3drc5zpdg7h7brazd5ax2777g-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/0nck10z3drc5zpdg7h7brazd5ax2777g-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/0nck10z3drc5zpdg7h7brazd5ax2777g-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/ddj2w2shgmg00mih52vjy48dpxjm64ip-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>
