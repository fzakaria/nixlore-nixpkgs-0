From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_4_1: init at 4.1.0
Date: Sun, 25 Oct 2026 09:09:37 +0000
Message-ID: <562276.c6395773341@nixpkgs.nixlore.dev>
In-Reply-To: <562276@nixpkgs.nixlore.dev>
References: <562276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562276#issuecomment-6395773341
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562276`
Commit: `ebd8adae2ae614a114e1d412a0d897eb193dfe12`

---
### `aarch64-darwin`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- openssl_4_0

  ❌ 2 packages failed to build:

- python314Packages.devpi-web
- python313Packages.devpi-web

  ✅ 10 packages built:

- openssl_4_1
- nginx (nginxStable)
- nginxShibboleth
- nginxMainline
- python314Packages.devpi-server
- python314Packages.devpi-ldap
- devpi-server
- devpi-client
- python313Packages.devpi-server
- python313Packages.devpi-ldap

---

python314Packages.devpi-web
<pre>  /nix/store/7q2c5jnhpzg5n9dd2s9ap4rvyp970is1-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/d40d09zmsi8xazqbv96hjdvllacmv2mr-python3.14-readme-renderer-45.0/lib/python3.14/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/7q2c5jnhpzg5n9dd2s9ap4rvyp970is1-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/kpcqm8lfsv8fwdkb0s3b23ybwbm8mglk-python3.14-devpi-server-6.20.3/lib/python3.14/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
===== 1 failed, 189 passed, 1 skipped, 1 deselected, 16 warnings in 47.39s =====</pre>

python313Packages.devpi-web
<pre>  /nix/store/m692yqdyn0lxc66mb1qfchz752jlaqjv-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/ha90h5k7wcfgr2amqrlqqldb50921byg-python3.13-readme-renderer-45.0/lib/python3.13/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/m692yqdyn0lxc66mb1qfchz752jlaqjv-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/2hlmayazbcxw7wlpw2v0s4vvclfpiwgd-python3.13-devpi-server-6.20.3/lib/python3.13/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
===== 1 failed, 189 passed, 1 skipped, 1 deselected, 16 warnings in 48.73s =====</pre>
