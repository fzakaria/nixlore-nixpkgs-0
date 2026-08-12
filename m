From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelfUnstable: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 12 Aug 2026 19:05:33 +0000
Message-ID: <551840.c5271473055@nixpkgs.nixlore.dev>
In-Reply-To: <551840@nixpkgs.nixlore.dev>
References: <551840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551840#issuecomment-5271473055
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551840 --skip-package inventree`
Commit: `74380bfe95188655489159e94d0304e3cc643dca`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- netboxPlugins.netbox-custom-objects
- python313Packages.great-tables
- python314Packages.great-tables

  :white_check_mark: 91 packages built:

- aider-chat-full
- aider-chat-with-playwright
- authentik
- bottles
- bottles-unwrapped
- caja-dropbox
- d2
- dell-command-configure
- dropbox
- dropbox-cli
- froide
- froide-govplan
- gamescope
- hotspot
- hp-unified-linux-driver
- hyper-cmd-utils
- hypershell
- hyperssh
- lasuite-docs
- lasuite-drive
- lasuite-meet
- libfprint-2-tod1-broadcom
- libfprint-2-tod1-broadcom-cv3plus
- linkwarden
- mullvad-browser
- nero-umu
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- opengamepadui
- paperless-ngx
- patchelfUnstable
- pcloud
- peering-manager
- pinnwand
- playwright-mcp
- playwright-test
- pretalx
- python313Packages.django-filer
- python313Packages.django-filingcabinet
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.hebi-py
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pytest-playwright
- python313Packages.shiny
- python313Packages.strawberry-graphql-django
- python313Packages.streamlit-folium
- python313Packages.viser
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.hebi-py
- python314Packages.pytest-playwright
- python314Packages.shiny
- python314Packages.strawberry-graphql-django
- python314Packages.streamlit-folium
- python314Packages.viser
- radicle-desktop
- tandoor-recipes
- tor-browser
- umap
- weblate

---

Error logs: `x86_64-linux`

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>

python313Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /build/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
88 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 9.13s</pre>

python314Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /build/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
88 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 9.11s</pre>
