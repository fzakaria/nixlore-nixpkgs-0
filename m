From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.wagtail: 7.1.1 -> 7.2
Date: Fri, 14 Nov 2025 23:21:37 +0000
Message-ID: <461519.c3535024905@nixpkgs.nixlore.dev>
In-Reply-To: <461519@nixpkgs.nixlore.dev>
References: <461519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461519#issuecomment-3535024905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461519`
Commit: `012283fada96e7a76f1389bcf0227b48409c0b4c`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :white_check_mark: 12 packages built:

- python312Packages.django-modelsearch
- python312Packages.django-modelsearch.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :white_check_mark: 12 packages built:

- python312Packages.django-modelsearch
- python312Packages.django-modelsearch.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :white_check_mark: 12 packages built:

- python312Packages.django-modelsearch
- python312Packages.django-modelsearch.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :white_check_mark: 12 packages built:

- python312Packages.django-modelsearch
- python312Packages.django-modelsearch.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail.dist

---

Error logs: `x86_64-linux`

python312Packages.wagtail-modeladmin
<pre>    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/zsiywj0zzab933hlishbxcjfha2x1ipb-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

======================================================================
FAIL: test_post_invalid (wagtail_modeladmin.test.tests.test_simple_modeladmin.TestEditView.test_post_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/zsiywj0zzab933hlishbxcjfha2x1ipb-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 2.841s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.wagtail-modeladmin
<pre>  File &quot;/build/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9nyl4m8xgbcpcny6mry26fm5i67ik2b3-python3.13-django-4.2.26/lib/python3.13/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        real_count,
        ^^^^^^^^^^^
    ...&lt;3 lines&gt;...
        % (real_count, text_repr, count),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 3.991s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

---

Error logs: `aarch64-linux`

python312Packages.wagtail-modeladmin
<pre>    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/mzj3lpa0k09cy7s11jnr7fjjcfwjrivq-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

======================================================================
FAIL: test_post_invalid (wagtail_modeladmin.test.tests.test_simple_modeladmin.TestEditView.test_post_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/mzj3lpa0k09cy7s11jnr7fjjcfwjrivq-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 6.336s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.wagtail-modeladmin
<pre>  File &quot;/build/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hksb9a079w92nfvqa7cc4yzf4dd09wls-python3.13-django-4.2.26/lib/python3.13/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        real_count,
        ^^^^^^^^^^^
    ...&lt;3 lines&gt;...
        % (real_count, text_repr, count),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 6.024s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

---

Error logs: `x86_64-darwin`

python312Packages.wagtail-modeladmin
<pre>    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/48g8x2lqdlv8cp69954nqnzvj0mbzqd0-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

======================================================================
FAIL: test_post_invalid (wagtail_modeladmin.test.tests.test_simple_modeladmin.TestEditView.test_post_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-21224-3217970519/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/48g8x2lqdlv8cp69954nqnzvj0mbzqd0-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 3.068s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.wagtail-modeladmin
<pre>  File &quot;/nix/var/nix/builds/nix-25578-114025397/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mihg6s6xki8aa7nb5x6r8awr7fby3m2c-python3.13-django-4.2.26/lib/python3.13/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        real_count,
        ^^^^^^^^^^^
    ...&lt;3 lines&gt;...
        % (real_count, text_repr, count),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 3.205s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

---

Error logs: `aarch64-darwin`

python312Packages.wagtail-modeladmin
<pre>    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/mq3ycxg5cbv3lpyr0jrw7y1i3jz13jkz-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

======================================================================
FAIL: test_post_invalid (wagtail_modeladmin.test.tests.test_simple_modeladmin.TestEditView.test_post_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-95766-518446848/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
  File &quot;/nix/store/mq3ycxg5cbv3lpyr0jrw7y1i3jz13jkz-python3.12-django-4.2.26/lib/python3.12/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 5.078s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>

python313Packages.wagtail-modeladmin
<pre>  File &quot;/nix/var/nix/builds/nix-26330-1043523202/source/wagtail_modeladmin/test/tests/test_simple_modeladmin.py&quot;, line 748, in test_post_invalid
    self.assertContains(response, &quot;error-message&quot;, count=1)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/r9dc0jkv79k5ghyffw3zf4fz7jcb53hg-python3.13-django-4.2.26/lib/python3.13/site-packages/django/test/testcases.py&quot;, line 652, in assertContains
    self.assertEqual(
    ~~~~~~~~~~~~~~~~^
        real_count,
        ^^^^^^^^^^^
    ...&lt;3 lines&gt;...
        % (real_count, text_repr, count),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: 3 != 1 : Found 3 instances of &#x27;error-message&#x27; in response (expected 1)

----------------------------------------------------------------------
Ran 122 tests in 1.978s

FAILED (failures=2)
Destroying test database for alias &#x27;default&#x27;...</pre>
