From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.30.7 -> 1.30.8, nginxMainline: 1.31.9 -> 1.31.10
Date: Mon, 23 Nov 2026 17:01:59 +0000
Message-ID: <592164.c7108046879@nixpkgs.nixlore.dev>
In-Reply-To: <592164@nixpkgs.nixlore.dev>
References: <592164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592164#issuecomment-7108046879
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592164`
Commit: `e6281f8596a9872be6f2c758818fb04c4d131e95`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  ✅ 8 packages built:

- devpi-server
- nginx (nginxStable)
- nginxMainline
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- devpi-client

---

python313Packages.devpi-web
<pre>  /nix/store/7yx37da799ph5vcb94iralwznllc1hd1-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/pmx4w4yk9xkyy6gpypi0vxpfy3qsb3mq-python3.13-readme-renderer-45.0/lib/python3.13/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/7yx37da799ph5vcb94iralwznllc1hd1-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/yp0wvv489p5q8qcklb04all8n4bag15a-python3.13-devpi-server-6.20.3/lib/python3.13/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
= 1 failed, 189 passed, 1 skipped, 1 deselected, 16 warnings in 100.61s (0:01:40) =</pre>

python314Packages.devpi-web
<pre>  /nix/store/r6k1nw7wqqfd23mi96wwpki07h732hr4-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/1a845wjj2rzfifds0yb6qpznnzwqpzgp-python3.14-readme-renderer-45.0/lib/python3.14/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/r6k1nw7wqqfd23mi96wwpki07h732hr4-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/ci9n02i1hb32rz7bdfb8ysdypbcn3dwf-python3.14-devpi-server-6.20.3/lib/python3.14/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
= 1 failed, 189 passed, 1 skipped, 1 deselected, 16 warnings in 100.41s (0:01:40) =</pre>
