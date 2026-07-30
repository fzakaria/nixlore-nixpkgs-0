From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pretix: 2026.6.1 -> 2026.7.0
Date: Thu, 30 Jul 2026 22:51:23 +0000
Message-ID: <547559.c5137078625@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559#issuecomment-5137078625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547559`
Commit: `801357a6304e58535b64ca3895ec350c7fab3f6f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- authentik
- netboxPlugins.netbox-custom-objects
- pretalx

  :white_check_mark: 65 packages built:

- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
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
- peering-manager
- pretix
- python313Packages.django-cms
- python313Packages.django-countries
- python313Packages.django-formtools
- python313Packages.django-hierarkey
- python313Packages.django-q2
- python313Packages.django-querytagger
- python313Packages.django-ratelimit
- python313Packages.django-redis
- python313Packages.django-structlog
- python313Packages.django-two-factor-auth
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python313Packages.dockerflow
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.python-redis-lock
- python314Packages.django-cms
- python314Packages.django-countries
- python314Packages.django-formtools
- python314Packages.django-hierarkey
- python314Packages.django-q2
- python314Packages.django-querytagger
- python314Packages.django-ratelimit
- python314Packages.django-redis
- python314Packages.django-structlog
- python314Packages.django-two-factor-auth
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- python314Packages.dockerflow
- python314Packages.python-redis-lock
- weblate

---

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>

pretalx
<pre>                    msg += f&quot;\n{info}&quot;
                if verbose:
                    sqls = (q[&quot;sql&quot;] for q in context.captured_queries)
                    msg += &quot;\n\nQueries:\n========\n\n&quot; + &quot;\n\n&quot;.join(sqls)
                else:
                    msg += &quot; (add -v option to show queries)&quot;
&gt;               pytest.fail(msg)
E               Failed: Expected to perform 10 queries but 55 were done (add -v option to show queries)

/nix/store/knr6x0lwn46fbxdh1kgpvqxja4vfn662-python3.14-pytest-django-4.12.0/lib/python3.14/site-packages/pytest_django/fixtures.py:706: Failed
=========================== short test summary info ============================
FAILED src/tests/orga/views/integration/test_dashboard.py::test_event_list_view_admin_sees_all_events[1] - Failed: Expected to perform 5 queries but 6 were done (add -v option to sho...
FAILED src/tests/orga/views/integration/test_dashboard.py::test_event_list_view_admin_sees_all_events[3] - Failed: Expected to perform 5 queries but 6 were done (add -v option to sho...
FAILED src/tests/orga/views/integration/test_dashboard.py::test_organiser_list_view_admin_sees_all_organisers[1] - Failed: Expected to perform 6 queries but 7 were done (add -v option to sho...
FAILED src/tests/orga/views/integration/test_dashboard.py::test_organiser_list_view_admin_sees_all_organisers[3] - Failed: Expected to perform 6 queries but 7 were done (add -v option to sho...
FAILED src/tests/orga/views/integration/test_review.py::test_review_submission_post_creates_review[1] - Failed: Expected to perform 40 queries but 41 were done (add -v option to s...
FAILED src/tests/orga/views/integration/test_review.py::test_review_submission_post_creates_review[3] - Failed: Expected to perform 40 queries but 41 were done (add -v option to s...
FAILED src/tests/orga/views/integration/test_admin.py::test_admin_user_list_search_finds_users[1] - Failed: Expected to perform 10 queries but 27 were done (add -v option to s...
FAILED src/tests/orga/views/integration/test_admin.py::test_admin_user_list_search_finds_users[3] - Failed: Expected to perform 10 queries but 55 were done (add -v option to s...
================== 8 failed, 8783 passed, 2 skipped in 57.05s ==================</pre>
