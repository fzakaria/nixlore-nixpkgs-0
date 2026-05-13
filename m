From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: 1.30.0 -> 1.30.1, nginxMainline: 1.29.7 -> 1.31.0
Date: Wed, 13 May 2026 20:10:12 +0000
Message-ID: <519893.c4444836830@nixpkgs.nixlore.dev>
In-Reply-To: <519893@nixpkgs.nixlore.dev>
References: <519893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519893#issuecomment-4444836830
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519893`
Commit: [`f0bd65fd5583d0423e887babc6827f6e271b0ac0`](https://github.com/NixOS/nixpkgs/commit/f0bd65fd5583d0423e887babc6827f6e271b0ac0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0bd65fd5583d0423e887babc6827f6e271b0ac0..pull/519893/head))
Merge: [`ae20256982e5ed3b444d4f539c93d5a1f2fd946e`](https://github.com/NixOS/nixpkgs/commit/ae20256982e5ed3b444d4f539c93d5a1f2fd946e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25822711665

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.devpi-server
- python313Packages.devpi-server.dist
- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist
- python314Packages.devpi-server
- python314Packages.devpi-server.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 21 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.devpi-server
- python313Packages.devpi-server.dist
- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist
- python314Packages.devpi-server
- python314Packages.devpi-server.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.devpi-server
- python313Packages.devpi-server.dist
- python313Packages.devpi-web
- python313Packages.devpi-web.dist

  :white_check_mark: 12 packages built:

- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist
- python314Packages.devpi-server
- python314Packages.devpi-server.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---

Error logs: `aarch64-darwin`

python313Packages.devpi-server
<pre>FAILED test_devpi_server/test_replica_functional.py::TestMirrorIndexThings::test_releases_urlquoting_hash - assert 404 == 200
FAILED test_devpi_server/test_replica_functional.py::test_replicating_deleted_pypi_release - assert 404 == 200
FAILED test_devpi_server/test_streaming.py::TestStreaming::test_streaming_download[None-1.0-pkg1] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming.py::TestStreaming::test_streaming_download[False-1.1-pkg2] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming.py::TestStreaming::test_streaming_differing_content_size[2-1.2-pkg3] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming.py::TestStreaming::test_streaming_differing_content_size[0.5-1.3-pkg4] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming_replica.py::TestStreaming::test_streaming_download[None-1.0-pkg1] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming_replica.py::TestStreaming::test_streaming_download[False-1.1-pkg2] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming_replica.py::TestStreaming::test_streaming_differing_content_size[2-1.2-pkg3] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_streaming_replica.py::TestStreaming::test_streaming_differing_content_size[0.5-1.3-pkg4] - httpx.ReadTimeout: timed out
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_no_releases - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_releases - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_download_release_error - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_download_release - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_deleted_package - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_releases_urlquoting - assert 404 == 200
FAILED test_devpi_server/test_views.py::TestMirrorIndexThings::test_releases_urlquoting_hash - assert 404 == 200
FAILED test_devpi_server/test_views.py::test_delete_mirror - ValueError: not enough values to unpack (expected 1, got 0)
FAILED test_devpi_server/test_views.py::test_mirror_use_external_urls - ValueError: not enough values to unpack (expected 1, got 0)
==== 31 failed, 1096 passed, 1 deselected, 26 warnings in 693.39s (0:11:33) ====</pre>
