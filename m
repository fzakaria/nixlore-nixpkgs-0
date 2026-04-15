From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.django-filter: 25.1 -> 25.2
Date: Wed, 15 Apr 2026 22:30:28 +0000
Message-ID: <476880.c4256077974@nixpkgs.nixlore.dev>
In-Reply-To: <476880@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880#issuecomment-4256077974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476880`
Commit: `0015cfcdf25ddab2917501425de5abf861bf1dbf`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 14 packages failed to build:

- inventree
- inventree.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist

  :white_check_mark: 100 packages built:

- authentik
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python313Packages.django-countries
- python313Packages.django-countries.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-filter
- python313Packages.django-filter.dist
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-graphiql-debug-toolbar.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.graphene-django
- python313Packages.graphene-django.dist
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
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python314Packages.django-countries
- python314Packages.django-countries.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-filter
- python314Packages.django-filter.dist
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-graphiql-debug-toolbar.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.graphene-django
- python314Packages.graphene-django.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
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
<pre>    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 16.02629017829895 not less than or equal to 15

----------------------------------------------------------------------
Ran 749 tests in 116.687s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.pylint-django
<pre>unpacking source archive /nix/store/jh4vqpx5g91phzw731dddhs9mwlkjy4k-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pylint_django-2.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pylint_django-2.7.0-py3-none-any.whl
  - pylint&lt;4,&gt;=3.0 not satisfied by version 4.0.4</pre>
