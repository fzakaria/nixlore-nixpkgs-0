From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-oauth-toolkit: fix build
Date: Sat, 14 Nov 2026 06:32:37 +0000
Message-ID: <587962.c6873176244@nixpkgs.nixlore.dev>
In-Reply-To: <587962@nixpkgs.nixlore.dev>
References: <587962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587962#issuecomment-6873176244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587962`
Commit: `799c365f9bb7f7426e37f0c33fac04994599aadf`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- inventree
- froide
- froide-govplan

  ✅ 44 packages built:

- lasuite-docs
- authentik
- lasuite-drive
- lasuite-meet
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-config-backup
- python313Packages.django-oauth-toolkit
- peering-manager
- python314Packages.django-oauth-toolkit
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- pretalx
- paperless-ngx
- tandoor-recipes
- weblate

---

inventree
<pre>    raise exc_value
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/exception.py&quot;, line 55, in inner
    response = get_response(request)
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/base.py&quot;, line 185, in _get_response
    response = middleware_method(
        request, callback, callback_args, callback_kwargs
    )
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 267, in process_view
    if self.is_multifactor_logged_in(request):
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 249, in is_multifactor_logged_in
    did_use_passwordless_login(request)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
TypeError: did_use_passwordless_login() missing 1 required positional argument: &#x27;user&#x27;

----------------------------------------------------------------------
Ran 44 tests in 35.131s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>
