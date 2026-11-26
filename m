From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-{core,cli}: 1.15.23 -> 1.15.45
Date: Thu, 26 Nov 2026 12:14:19 +0000
Message-ID: <565450.c7191744639@nixpkgs.nixlore.dev>
In-Reply-To: <565450@nixpkgs.nixlore.dev>
References: <565450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565450#issuecomment-7191744639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565450`
Commit: `93e2b945bb04ab0ee90c48fb3618a5d5da5eb2b8`

---
### `x86_64-linux`

  ✅ 7 packages built:

- python313Packages.crewai-core
- python314Packages.crewai-core
- python314Packages.crewai-cli
- python313Packages.crewai-cli
- python314Packages.crewai
- crewai
- python313Packages.crewai

---
### `aarch64-linux`

  ✅ 7 packages built:

- python314Packages.crewai-core
- python314Packages.crewai-cli
- python313Packages.crewai-core
- python313Packages.crewai-cli
- python314Packages.crewai
- crewai
- python313Packages.crewai

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.crewai-core
- python314Packages.crewai-core
- python313Packages.crewai-cli
- python314Packages.crewai-cli

---

python313Packages.crewai-core
<pre>
../../../../../../../store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-60999-3167184295/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-60999-3167184295/source/pytest-cache-files-z369bkca&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../../../../store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-60999-3167184295/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-60999-3167184295/source/pytest-cache-files-bgr_6evg&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_plus_api_proxy.py::test_requests_go_through_the_proxy_the_machine_names - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_in_a_cgi_process_an_uppercase_http_proxy_is_ignored - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_in_a_cgi_process_a_lowercase_http_proxy_still_applies - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_hosts_in_no_proxy_are_reached_directly - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_without_proxy_settings_requests_go_directly - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_with_no_proxy_variable_the_os_proxy_settings_apply - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_a_proxy_a_project_env_sets_after_startup_is_not_used - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_zip_deploy_uploads_go_through_the_proxy - PermissionError: [Errno 1] Operation not permitted
=========== 145 passed, 1 deselected, 12 warnings, 8 errors in 2.61s ===========</pre>

python314Packages.crewai-core
<pre>
../../../../../../../store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-61117-2699786396/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-61117-2699786396/source/pytest-cache-files-e3lrxk32&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../../../../store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/m132w98hq55bz6apnrl554q6ghpb57pc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-61117-2699786396/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/var/nix/builds/nix-61117-2699786396/source/pytest-cache-files-ni5u24l_&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_plus_api_proxy.py::test_requests_go_through_the_proxy_the_machine_names - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_in_a_cgi_process_an_uppercase_http_proxy_is_ignored - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_in_a_cgi_process_a_lowercase_http_proxy_still_applies - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_hosts_in_no_proxy_are_reached_directly - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_without_proxy_settings_requests_go_directly - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_with_no_proxy_variable_the_os_proxy_settings_apply - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_a_proxy_a_project_env_sets_after_startup_is_not_used - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_plus_api_proxy.py::test_zip_deploy_uploads_go_through_the_proxy - PermissionError: [Errno 1] Operation not permitted
=========== 145 passed, 1 deselected, 12 warnings, 8 errors in 2.58s ===========</pre>
