From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django_5: 5.2.9 -> 5.2.11
Date: Thu, 05 Feb 2026 01:47:27 +0000
Message-ID: <487069.c3850622917@nixpkgs.nixlore.dev>
In-Reply-To: <487069@nixpkgs.nixlore.dev>
References: <487069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487069#issuecomment-3850622917
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487069`
Commit: [`c2ff3aaf29dbc2bcd67870f85d41fb70aaeab01e`](https://github.com/NixOS/nixpkgs/commit/c2ff3aaf29dbc2bcd67870f85d41fb70aaeab01e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2ff3aaf29dbc2bcd67870f85d41fb70aaeab01e..pull/487069/head))
Merge: [`7c59bf9d25e2d7a965334ed7aa8c303a0776a591`](https://github.com/NixOS/nixpkgs/commit/7c59bf9d25e2d7a965334ed7aa8c303a0776a591)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/21691892847

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 68 packages failed to build:

- authentik
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django_5 (python312Packages.django_5_2)
- python312Packages.django_5.dist (python312Packages.django_5_2.dist)
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django_5 (python313Packages.django_5_2)
- python313Packages.django_5.dist (python313Packages.django_5_2.dist)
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
- tandoor-recipes
- umap
- umap.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python312Packages.django_5
<pre>    ^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/swzvmdik2lda6awycb9mvvgj7rxh01va-python3-3.12.12/lib/python3.12/unittest/case.py&quot;, line 715, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^^^
AssertionError: 2.4556881290131596 not less than or equal to 2

----------------------------------------------------------------------
Ran 18113 tests in 895.120s

FAILED (failures=1, skipped=1432, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

python313Packages.django_5
<pre>    ^^^^^^^^^^^
  File &quot;/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 2.4574429070622688 not less than or equal to 2

----------------------------------------------------------------------
Ran 18113 tests in 883.292s

FAILED (failures=1, skipped=1432, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 68 packages failed to build:

- authentik
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django_5 (python312Packages.django_5_2)
- python312Packages.django_5.dist (python312Packages.django_5_2.dist)
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django_5 (python313Packages.django_5_2)
- python313Packages.django_5.dist (python313Packages.django_5_2.dist)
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
- tandoor-recipes
- umap
- umap.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python312Packages.django_5
<pre>    ^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/dwvf5w9pvxcdqc82f3i8yfz20a6h44j7-python3-3.12.12/lib/python3.12/unittest/case.py&quot;, line 715, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^^^
AssertionError: 3.4453867732719017 not less than or equal to 2

----------------------------------------------------------------------
Ran 18113 tests in 595.514s

FAILED (failures=1, skipped=1432, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

python313Packages.django_5
<pre>    ^^^^^^^^^^^
  File &quot;/nix/store/0jbrr35bprycrn35mszf2ddnm81slpg7-python3-3.13.11/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 3.5813322350643486 not less than or equal to 2

----------------------------------------------------------------------
Ran 18113 tests in 598.652s

FAILED (failures=1, skipped=1432, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 38 packages failed to build:

- froide-govplan
- froide-govplan.dist
- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- paperless-ngx
- paperless-ngx.dist
- python312Packages.django_5 (python312Packages.django_5_2)
- python312Packages.django_5.dist (python312Packages.django_5_2.dist)
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django_5 (python313Packages.django_5_2)
- python313Packages.django_5.dist (python313Packages.django_5_2.dist)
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
- tandoor-recipes

---

Error logs: `x86_64-darwin`

python312Packages.django_5
<pre>
======================================================================
FAIL: test_timezones (utils_tests.test_dateformat.DateFormatTests.test_timezones) (specifier=&#x27;U&#x27;)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-5873-2512829631/source/tests/utils_tests/test_dateformat.py&quot;, line 174, in test_timezones
    self.assertEqual(
AssertionError: &#x27;300319200&#x27; != &#x27;300315600&#x27;
- 300319200
?      ^^
+ 300315600
?      ^^

----------------------------------------------------------------------
Ran 18113 tests in 1581.879s

FAILED (failures=9, skipped=1433, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

python313Packages.django_5
<pre>  File &quot;/nix/build/nix-5873-2512829644/source/tests/utils_tests/test_dateformat.py&quot;, line 174, in test_timezones
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        dateformat.format(my_birthday, specifier), expected
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: &#x27;300319200&#x27; != &#x27;300315600&#x27;
- 300319200
?      ^^
+ 300315600
?      ^^

----------------------------------------------------------------------
Ran 18113 tests in 1072.999s

FAILED (failures=9, skipped=1433, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 38 packages failed to build:

- froide-govplan
- froide-govplan.dist
- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_4)
- paperless-ngx
- paperless-ngx.dist
- python312Packages.django_5 (python312Packages.django_5_2)
- python312Packages.django_5.dist (python312Packages.django_5_2.dist)
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django_5 (python313Packages.django_5_2)
- python313Packages.django_5.dist (python313Packages.django_5_2.dist)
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
- tandoor-recipes

---

Error logs: `aarch64-darwin`

python312Packages.django_5
<pre>
======================================================================
FAIL: test_timezones (utils_tests.test_dateformat.DateFormatTests.test_timezones) (specifier=&#x27;U&#x27;)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-2684-3249342039/source/tests/utils_tests/test_dateformat.py&quot;, line 174, in test_timezones
    self.assertEqual(
AssertionError: &#x27;300319200&#x27; != &#x27;300315600&#x27;
- 300319200
?      ^^
+ 300315600
?      ^^

----------------------------------------------------------------------
Ran 18113 tests in 812.109s

FAILED (failures=9, skipped=1433, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>

python313Packages.django_5
<pre>  File &quot;/nix/build/nix-2684-3249342041/source/tests/utils_tests/test_dateformat.py&quot;, line 174, in test_timezones
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        dateformat.format(my_birthday, specifier), expected
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: &#x27;300319200&#x27; != &#x27;300315600&#x27;
- 300319200
?      ^^
+ 300315600
?      ^^

----------------------------------------------------------------------
Ran 18113 tests in 826.345s

FAILED (failures=9, skipped=1433, expected failures=5)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>
