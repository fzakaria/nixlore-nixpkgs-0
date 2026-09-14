From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 18:42:42 +0000
Message-ID: <540351.c5668913915@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5668913915
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready to review finally!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351`
Commit: `30722b0d306cfe647e7d8e777136ada04c12e132`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- irrd
- python314Packages.djoser
- python313Packages.djoser

  ✅ 84 packages built:

- froide
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netbox (netbox_4_6)
- canaille
- netboxPlugins.netbox-lifecycle
- inventree
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- lasuite-drive
- netboxPlugins.netbox-bgp
- pgadmin4
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- lasuite-meet
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-napalm-plugin
- authentik
- netboxPlugins.netbox-config-backup
- lasuite-docs
- peering-manager
- froide-govplan
- python313Packages.unicode-segmentation-rs
- python313Packages.django-countries
- python313Packages.social-auth-core
- python313Packages.webauthn
- pgadmin4-desktopmode
- python313Packages.django-filter
- python313Packages.wagtail-modeladmin
- pretalx
- python314Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-tables2
- python313Packages.django-tables2
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.social-auth-core
- python313Packages.flask-security
- python314Packages.translate-toolkit
- python314Packages.unicode-segmentation-rs
- python313Packages.translation-finder
- python313Packages.translate-toolkit
- python313Packages.weblate-language-data
- python313Packages.django-otp-webauthn
- python314Packages.webauthn
- python313Packages.graphene-django
- python313Packages.drf-spectacular
- python314Packages.translation-finder
- python313Packages.drf-standardized-errors
- python313Packages.pylint-django
- python314Packages.wagtail
- python313Packages.social-auth-app-django
- python314Packages.django-countries
- python314Packages.weblate-language-data
- pretix
- python314Packages.django-otp-webauthn
- python314Packages.social-auth-app-django
- python314Packages.weblate-schemas
- python314Packages.drf-spectacular
- python313Packages.django-filingcabinet
- python313Packages.weblate-schemas
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-localize
- python314Packages.wagtail-factories
- python314Packages.django-filingcabinet
- python313Packages.wagtail-localize
- python313Packages.wagtail
- python313Packages.wagtail-factories
- paperless-ngx
- umap
- tandoor-recipes
- weblate

---

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 122 warnings in 101.81s (0:01:41) ===========
stopping postgresql
waiting for server to shut down....2026-09-14 17:53:54.004 UTC [1246] LOG:  received fast shutdown request
2026-09-14 17:53:54.004 UTC [1246] LOG:  aborting any active transactions
2026-09-14 17:53:54.006 UTC [1246] LOG:  background worker &quot;logical replication launcher&quot; (PID 1255) exited with exit code 1
2026-09-14 17:53:54.007 UTC [1250] LOG:  shutting down
2026-09-14 17:53:54.007 UTC [1250] LOG:  checkpoint starting: shutdown immediate
2026-09-14 17:53:54.908 UTC [1250] LOG:  checkpoint complete: wrote 362 buffers (2.2%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.006 s, sync=0.102 s, total=0.902 s; sync files=23249, longest=0.003 s, average=0.001 s; distance=22854 kB, estimate=22854 kB; lsn=0/31FCF18, redo lsn=0/31FCF18
2026-09-14 17:53:54.918 UTC [1246] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.djoser
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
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
* Building wheel...
Successfully built djoser-2.3.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for djoser-2.3.3-py3-none-any.whl
  - social-auth-app-django&lt;6.0.0,&gt;=5.0.0 not satisfied by version 6.0.1</pre>
