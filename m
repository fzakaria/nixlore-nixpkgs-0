From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-doc: update source
Date: Sun, 17 May 2026 16:04:00 +0000
Message-ID: <521271.c4471310248@nixpkgs.nixlore.dev>
In-Reply-To: <521271@nixpkgs.nixlore.dev>
References: <521271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521271#issuecomment-4471310248
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521271`
Commit: `9cc41a9719fda586d4887ab6f2d0aa03992416d1`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web

  :white_check_mark: 10 packages built:

- angie
- nginx (nginxStable)
- nginx-doc
- nginxMainline
- nginxShibboleth
- openresty
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network

---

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
==== 31 failed, 1096 passed, 1 deselected, 26 warnings in 573.51s (0:09:33) ====</pre>
