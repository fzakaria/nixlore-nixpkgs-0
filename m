From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add support for bash/zsh completions
Date: Thu, 13 Nov 2025 16:03:17 +0000
Message-ID: <458634.c3528514731@nixpkgs.nixlore.dev>
In-Reply-To: <458634@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634#issuecomment-3528514731
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458634`
Commit: [`50d8390bc7599dd216a523586d80b7310ee0e932`](https://github.com/NixOS/nixpkgs/commit/50d8390bc7599dd216a523586d80b7310ee0e932) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50d8390bc7599dd216a523586d80b7310ee0e932..pull/458634/head))
Merge: [`ee68619cee367f193deecf72fcf60c4997c787cf`](https://github.com/NixOS/nixpkgs/commit/ee68619cee367f193deecf72fcf60c4997c787cf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19337483222

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- buildstream
- buildstream.dist

---

Error logs: `x86_64-linux`

buildstream
<pre>FAILED tests/frontend/push.py::test_push_already_cached - AssertionError: No elements should have been pushed since the cache was pop...
FAILED tests/frontend/push.py::test_build_remote_option[ignore_project_caches-with_cli_remote] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_build_remote_option[ignore_project_caches-without_cli_remote] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_build_remote_option[include_project_caches-with_cli_remote] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_build_remote_option[include_project_caches-without_cli_remote] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_no_strict[buildtrees] - AssertionError
FAILED tests/frontend/push.py::test_push_no_strict[normal] - AssertionError
FAILED tests/sourcecache/fetch.py::test_source_fetch - AssertionError
FAILED tests/sourcecache/push.py::test_push_pull - AssertionError
FAILED tests/frontend/remote-caches.py::test_source_artifact_caches - AssertionError
FAILED tests/frontend/remote-caches.py::test_source_cache_empty_artifact_cache - AssertionError
FAILED tests/sourcecache/workspace.py::test_workspace_open_no_source_push - AssertionError
FAILED tests/artifactcache/junctions.py::test_push_pull - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull[None] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull[connection_config1] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull_tree - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/push.py::test_push - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/push.py::test_push_split - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/sourcecache/push.py::test_build_push_source_twice - AssertionError: assert &#x27;Pushed source&#x27; not in &#x27;[--:--:--][... failed 0 \n&#x27;
= 68 failed, 1374 passed, 251 skipped, 32 xfailed, 107 warnings in 260.75s (0:04:20) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- buildstream
- buildstream.dist

---

Error logs: `aarch64-linux`

buildstream
<pre>FAILED tests/frontend/pull.py::test_pull_access_rights - AssertionError
FAILED tests/frontend/pull.py::test_pull_artifact - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/pull.py::test_dynamic_build_plan - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_artifact - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_fails_with_on_error_continue - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_deps[build-expected_states0] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_deps[none-expected_states1] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/frontend/push.py::test_push_deps[run-expected_states2] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw2/...
FAILED tests/sourcecache/fetch.py::test_source_fetch - AssertionError
FAILED tests/sourcecache/push.py::test_push_pull - AssertionError
FAILED tests/sourcecache/workspace.py::test_workspace_open_no_source_push - AssertionError
FAILED tests/sourcecache/push.py::test_build_push_source_twice - AssertionError: assert &#x27;Pushed source&#x27; not in &#x27;[--:--:--][... failed 0 \n&#x27;
FAILED tests/artifactcache/junctions.py::test_push_pull - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull[None] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull[connection_config1] - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/pull.py::test_pull_tree - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/push.py::test_push - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
FAILED tests/artifactcache/push.py::test_push_split - IsADirectoryError: [Errno 21] Is a directory: &#x27;/build/source/tmp/popen-gw0/...
= 68 failed, 1373 passed, 252 skipped, 32 xfailed, 107 warnings in 243.68s (0:04:03) =</pre>
