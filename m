From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-web: 5.0.1 -> 5.0.2
Date: Fri, 20 Mar 2026 01:13:38 +0000
Message-ID: <501458.c4094713843@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458#issuecomment-4094713843
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#501458](https://github.com/NixOS/nixpkgs/pull/501458)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501458`
Commit: [`22bae6619b6ec630e8d39c916a49614cb284c29b`](https://github.com/NixOS/nixpkgs/commit/22bae6619b6ec630e8d39c916a49614cb284c29b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22bae6619b6ec630e8d39c916a49614cb284c29b..pull/501458/head))
Merge: [`475a12702c1bfce046b96c8b0de1e0874f47d3fc`](https://github.com/NixOS/nixpkgs/commit/475a12702c1bfce046b96c8b0de1e0874f47d3fc)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23323044660

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---

Error logs: `x86_64-darwin`

python313Packages.devpi-web
<pre>tests/test_views_docs.py::test_docs_raw_projectname[False]
tests/test_views_docs.py::test_docs_latest[True]
tests/test_views_docs.py::test_docs_latest[False]
tests/test_views_docs.py::test_docs_stable[True]
tests/test_views_docs.py::test_docs_stable[False]
  /nix/store/6h2zdmzaml9b2j49fcix6lg9g7q4jc7x-python3.13-webob-1.8.9/lib/python3.13/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views_misc.py::test_refresh_button
  /nix/store/6h2zdmzaml9b2j49fcix6lg9g7q4jc7x-python3.13-webob-1.8.9/lib/python3.13/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/h09ij1i32vkzgmy9c1gmjbp9shwr7ni9-python3.13-devpi-server-6.19.2/lib/python3.13/site-packages/devpi_server/config.py:1088: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_whoosh_index.py::test_dont_index_deleted_mirror - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
============ 190 passed, 13 warnings, 1 error in 124.46s (0:02:04) =============</pre>

python314Packages.devpi-web
<pre>tests/test_views_docs.py::test_docs_raw_projectname[False]
tests/test_views_docs.py::test_docs_latest[True]
tests/test_views_docs.py::test_docs_latest[False]
tests/test_views_docs.py::test_docs_stable[True]
tests/test_views_docs.py::test_docs_stable[False]
  /nix/store/yyh0k6n7l0nwdlbasspn7i3p4sn9zmyn-python3.14-webob-1.8.9/lib/python3.14/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views_misc.py::test_refresh_button
  /nix/store/yyh0k6n7l0nwdlbasspn7i3p4sn9zmyn-python3.14-webob-1.8.9/lib/python3.14/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/mmcypsiy8i35hni5k769kghh2ks4wwl3-python3.14-devpi-server-6.19.2/lib/python3.14/site-packages/devpi_server/config.py:1088: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_whoosh_index.py::test_dont_index_deleted_mirror - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
============ 190 passed, 13 warnings, 1 error in 121.79s (0:02:01) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

---

Error logs: `aarch64-darwin`

python313Packages.devpi-web
<pre>tests/test_views_docs.py::test_docs_raw_projectname[False]
tests/test_views_docs.py::test_docs_latest[True]
tests/test_views_docs.py::test_docs_latest[False]
tests/test_views_docs.py::test_docs_stable[True]
tests/test_views_docs.py::test_docs_stable[False]
  /nix/store/qfnj1wk1xyg29n43pfv82hx160y0fcf2-python3.13-webob-1.8.9/lib/python3.13/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views_misc.py::test_refresh_button
  /nix/store/qfnj1wk1xyg29n43pfv82hx160y0fcf2-python3.13-webob-1.8.9/lib/python3.13/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/hzjdqbs9a99bi7rmawkc8v1lqzsvn4iw-python3.13-devpi-server-6.19.2/lib/python3.13/site-packages/devpi_server/config.py:1088: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_whoosh_index.py::test_dont_index_deleted_mirror - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
============= 190 passed, 13 warnings, 1 error in 97.00s (0:01:37) =============</pre>

python314Packages.devpi-web
<pre>tests/test_views_docs.py::test_docs_raw_projectname[False]
tests/test_views_docs.py::test_docs_latest[True]
tests/test_views_docs.py::test_docs_latest[False]
tests/test_views_docs.py::test_docs_stable[True]
tests/test_views_docs.py::test_docs_stable[False]
  /nix/store/md4jjsadcg6dli26fv1nlxlysykqgmsh-python3.14-webob-1.8.9/lib/python3.14/site-packages/webob/response.py:1206: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow() + timedelta(seconds=seconds)

tests/test_views_misc.py::test_refresh_button
  /nix/store/md4jjsadcg6dli26fv1nlxlysykqgmsh-python3.14-webob-1.8.9/lib/python3.14/site-packages/webob/response.py:1199: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self.expires = datetime.utcnow()

tests/test_views_misc.py::TestReplicaStatusView::test_role
  /nix/store/3cwmxzr62rwrrzna4wd9rmpicc5g6h3i-python3.14-devpi-server-6.19.2/lib/python3.14/site-packages/devpi_server/config.py:1088: DeprecationWarning: The --master-url option is deprecated, use --primary-url instead.
    if self.primary_url:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_whoosh_index.py::test_dont_index_deleted_mirror - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
============= 190 passed, 13 warnings, 1 error in 96.42s (0:01:36) =============</pre>
