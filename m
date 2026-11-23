From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.30.7 -> 1.30.8, nginxMainline: 1.31.9 -> 1.31.10
Date: Mon, 23 Nov 2026 20:27:26 +0000
Message-ID: <592164.c7113088342@nixpkgs.nixlore.dev>
In-Reply-To: <592164@nixpkgs.nixlore.dev>
References: <592164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592164#issuecomment-7113088342
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592164 --tests`
Commit: `e6281f8596a9872be6f2c758818fb04c4d131e95`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  ✅ 45 tests built:

- devpi-server.tests.version (python314Packages.devpi-server.tests.version)
- devpi-server.tests.devpi-server (python313Packages.devpi-server.tests.devpi-server, python314Packages.devpi-server.tests.devpi-server)
- nginx.tests.acme-integration (nginxMainline.tests.acme-integration, nginxStable.tests.acme-integration)
- nginx.tests.acme-integration-without-reload (nginxMainline.tests.acme-integration-without-reload, nginxStable.tests.acme-integration-without-reload)
- nginx.tests.auth (nginxStable.tests.auth)
- nginx.tests.basic (nginxStable.tests.basic)
- nginx.tests.dynamic-modules (nginxStable.tests.dynamic-modules)
- nginx.tests.etag (nginxStable.tests.etag)
- nginx.tests.etag-compression (nginxStable.tests.etag-compression)
- nginx.tests.globalredirect (nginxStable.tests.globalredirect)
- nginx.tests.grpc-error-pages (nginxStable.tests.grpc-error-pages)
- nginx.tests.http3 (nginxStable.tests.http3)
- nginx.tests.lua (nginxStable.tests.lua)
- nginx.tests.mime (nginxStable.tests.mime)
- nginx.tests.modsecurity (nginxStable.tests.modsecurity)
- nginx.tests.moreheaders (nginxStable.tests.moreheaders)
- nginx.tests.njs (nginxStable.tests.njs)
- nginx.tests.otel (nginxStable.tests.otel)
- nginx.tests.proxyprotocol (nginxStable.tests.proxyprotocol)
- nginx.tests.pubhtml (nginxStable.tests.pubhtml)
- nginx.tests.sso (nginxStable.tests.sso)
- nginx.tests.status-page (nginxStable.tests.status-page)
- nginx.tests.tmpdir (nginxStable.tests.tmpdir)
- nginx.tests.unix-socket (nginxStable.tests.unix-socket)
- nginxMainline.tests.auth
- nginxMainline.tests.basic
- nginxMainline.tests.dynamic-modules
- nginxMainline.tests.etag
- nginxMainline.tests.etag-compression
- nginxMainline.tests.globalredirect
- nginxMainline.tests.grpc-error-pages
- nginxMainline.tests.http3
- nginxMainline.tests.lua
- nginxMainline.tests.mime
- nginxMainline.tests.modsecurity
- nginxMainline.tests.moreheaders
- nginxMainline.tests.njs
- nginxMainline.tests.otel
- nginxMainline.tests.proxyprotocol
- nginxMainline.tests.pubhtml
- nginxMainline.tests.sso
- nginxMainline.tests.status-page
- nginxMainline.tests.tmpdir
- nginxMainline.tests.unix-socket
- python313Packages.devpi-server.tests.version

  ✅ 9 packages built:

- devpi-server
- devpi-client
- nginx (nginxStable)
- nginxMainline
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- tests.testers.lycheeLinkCheck.network

---

python313Packages.devpi-web
<pre>  /nix/store/nja0kjm9s8m954kyzznfvqkl40vcir1y-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/fcnq9f0r9lpj7hnlqqypslmprbppjx2w-python3.13-readme-renderer-45.0/lib/python3.13/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/nja0kjm9s8m954kyzznfvqkl40vcir1y-python3.13-webob-1.8.10/lib/python3.13/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/27kpgrlmqvrbl08lzdfbm2cf3sb857dp-python3.13-devpi-server-6.20.3/lib/python3.13/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
======= 1 failed, 190 passed, 1 skipped, 16 warnings in 84.66s (0:01:24) =======</pre>

python314Packages.devpi-web
<pre>  /nix/store/1m51ys852jl33fa0mqj20vzkxrgqhz8s-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views.py::test_markdown_description_with_content_type
  /nix/store/bvwdi82amvrfxsnhgbm01v0r323r6gjz-python3.14-readme-renderer-45.0/lib/python3.14/site-packages/readme_renderer/markdown.py:82: UserWarning: Markdown renderers are not available. Install &#x27;readme_renderer[md]&#x27; to enable Markdown rendering.
    warnings.warn(_EXTRA_WARNING)

tests/test_views_misc.py::test_refresh_button
  /nix/store/1m51ys852jl33fa0mqj20vzkxrgqhz8s-python3.14-webob-1.8.10/lib/python3.14/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/mmv4xcrfh6vgdc04vwz4cx2nyzdyspsc-python3.14-devpi-server-6.20.3/lib/python3.14/site-packages/devpi_server/config.py:1090: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_views.py:668: Needs inheritance_rules
FAILED tests/test_views.py::test_markdown_description_with_content_type - assert False
======= 1 failed, 190 passed, 1 skipped, 16 warnings in 88.04s (0:01:28) =======</pre>
