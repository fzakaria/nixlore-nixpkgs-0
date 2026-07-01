From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.60.0 -> 1.61.1
Date: Wed, 01 Jul 2026 08:47:38 +0000
Message-ID: <536618.c4852309176@nixpkgs.nixlore.dev>
In-Reply-To: <536618@nixpkgs.nixlore.dev>
References: <536618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536618#issuecomment-4852309176
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536618`
Commit: `a87d31655c337b2a02a9f10e28eb35454b9c4ff7`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 16 packages failed to build:

- froide-govplan
- python313Packages.batchspawner
- python313Packages.dockerspawner
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.oauthenticator
- python314Packages.batchspawner
- python314Packages.dockerspawner
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.oauthenticator
- wapiti

  :white_check_mark: 71 packages built:

- aider-chat-with-playwright
- changedetection-io
- lacus
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- paperless-ngx
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python313Packages.django-filer
- python313Packages.django-filingcabinet
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.great-tables
- python313Packages.lacuscore
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwrightcapture
- python313Packages.pycookiecheat
- python313Packages.pytest-playwright
- python313Packages.reflex
- python313Packages.shiny
- python313Packages.strawberry-django
- python313Packages.streamlit-folium
- python313Packages.viser
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.great-tables
- python314Packages.lacuscore
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.reflex
- python314Packages.shiny
- python314Packages.streamlit-folium
- python314Packages.viser
- pytr
- radicle-desktop
- shot-scraper
- tandoor-recipes
- theharvester
- urlwatch
- xnldorker
- xnlinkfinder

---

Error logs: `aarch64-darwin`

python313Packages.jupyterhub
<pre>152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
150    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
146    jupyterhub/tests/test_shares.py::test_single_shared_api[users-read:users:shares!user=SHARE_WITH-200-403]
============================= slowest 10 durations =============================
75.25s call     jupyterhub/tests/test_app.py::test_token_app
58.81s call     jupyterhub/tests/test_app.py::test_generate_config
20.91s call     jupyterhub/tests/test_app.py::test_revoke_blocked_users
18.37s call     jupyterhub/tests/test_app.py::test_help_all
17.32s setup    jupyterhub/tests/test_internal_ssl_connections_external_authorities.py::test_connection_hub_with_external_ssl_authority
17.11s call     jupyterhub/tests/test_app.py::test_resume_spawners
16.14s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
13.84s setup    jupyterhub/tests/test_internal_ssl_connections.py::test_connection_hub_wrong_certs
10.89s call     jupyterhub/tests/test_roles.py::test_config_role_users
10.02s call     jupyterhub/tests/test_app.py::test_show_config
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_show_config - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/mfkdmplffnbc0av8r6pknl796a...
FAILED jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config - assert None == 1
==== 2 failed, 351 passed, 16 deselected, 22 warnings in 528.07s (0:08:48) =====</pre>

python314Packages.jupyterhub
<pre>152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
146    jupyterhub/tests/test_shares.py::test_single_shared_api[users-read:users:shares!user=SHARE_WITH-200-403]
============================= slowest 10 durations =============================
70.72s call     jupyterhub/tests/test_app.py::test_generate_config
58.51s call     jupyterhub/tests/test_app.py::test_token_app
34.64s call     jupyterhub/tests/test_app.py::test_help_all
22.48s call     jupyterhub/tests/test_app.py::test_resume_spawners
18.00s call     jupyterhub/tests/test_app.py::test_revoke_blocked_users
16.65s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
10.05s call     jupyterhub/tests/test_app.py::test_show_config
9.09s setup    jupyterhub/tests/test_internal_ssl_connections.py::test_connection_hub_wrong_certs
8.71s setup    jupyterhub/tests/test_internal_ssl_connections_external_authorities.py::test_connection_hub_with_external_ssl_authority
5.68s call     jupyterhub/tests/test_app.py::test_init_tokens
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_show_config - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/bz7r3a1x3xby7ilac2ngzwr0sz...
FAILED jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config - assert None == 1
==== 2 failed, 351 passed, 16 deselected, 24 warnings in 563.93s (0:09:23) =====</pre>

wapiti
<pre>../../../../../store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642
  /nix/store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    return expr.setParseAction(lambda x: FAnd(x) if len(x) != 1 else x)

../../../../../store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664
  /nix/store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664: PyparsingDeprecationWarning: &#x27;parseString&#x27; deprecated - use &#x27;parse_string&#x27;
    flt = bnf.parseString(s, parseAll=True)[0]

../../../../../store/8wqw59aqz0j77plrn9bp7gpy2brykknm-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466
  /nix/store/8wqw59aqz0j77plrn9bp7gpy2brykknm-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466: PyparsingDeprecationWarning: &#x27;parseAll&#x27; argument is deprecated, use &#x27;parse_all&#x27;
    return fn(self, *args, **kwargs)

../../../../../store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24
  /nix/store/7lqh6kjfvzacimd4xg4b6kpwqpqddyqd-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24: PyparsingDeprecationWarning: &#x27;leaveWhitespace&#x27; deprecated - use &#x27;leave_whitespace&#x27;
    ).leaveWhitespace()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/web/test_explorer.py::test_explorer_for_non_existing_files - AssertionError: assert set() == {&#x27;http://127....0/target.php&#x27;}
==== 1 failed, 453 passed, 139 deselected, 40 warnings in 117.63s (0:01:57) ====</pre>
