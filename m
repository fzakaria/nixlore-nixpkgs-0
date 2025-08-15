From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.135.2 -> 1.136.0
Date: Fri, 15 Aug 2025 22:12:11 +0000
Message-ID: <433164.c3192877692@nixpkgs.nixlore.dev>
In-Reply-To: <433164@nixpkgs.nixlore.dev>
References: <433164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433164#issuecomment-3192877692
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433164`
Commit: [`df7d67cf28156b1efbdb035ac5e987ab8496b579`](https://github.com/NixOS/nixpkgs/commit/df7d67cf28156b1efbdb035ac5e987ab8496b579) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df7d67cf28156b1efbdb035ac5e987ab8496b579..pull/433164/head))
Merge: [`41b8dc76ef8e8c56a38746d62e94f5e418e1cf98`](https://github.com/NixOS/nixpkgs/commit/41b8dc76ef8e8c56a38746d62e94f5e418e1cf98)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17000104802

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 13 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 13 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 8 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

Error logs: `x86_64-darwin`

matrix-synapse-plugins.matrix-synapse-ldap3
<pre>  /nix/store/687kifjxwa82s2j015iv8zqr1xjhz92c-matrix-synapse-1.136.0/lib/python3.13/site-packages/synapse/http/connectproxyclient.py:265: DeprecationWarning: twisted.web.http.HTTPClient was deprecated in Twisted 24.7.0: Use twisted.web.client.Agent instead.
    class HTTPConnectSetupClient(http.HTTPClient):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_single_email - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_no_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_unknown_user - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_correct_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_incorrect_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_unknown_user_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
======================== 14 failed, 8 warnings in 4.27s ========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist

  :white_check_mark: 8 packages built:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

Error logs: `aarch64-darwin`

matrix-synapse-plugins.matrix-synapse-ldap3
<pre>  /nix/store/1ky5msqwvjz46qv72zqipsibz3rd85q8-matrix-synapse-1.136.0/lib/python3.13/site-packages/synapse/http/connectproxyclient.py:265: DeprecationWarning: twisted.web.http.HTTPClient was deprecated in Twisted 24.7.0: Use twisted.web.client.Agent instead.
    class HTTPConnectSetupClient(http.HTTPClient):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryTestCase::test_single_email - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_email_login - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_ad.py::LdapActiveDirectoryDefaultDomainTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_correct_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_incorrect_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_no_pwd - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSimpleTestCase::test_unknown_user - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_correct_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_incorrect_pwd_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
FAILED tests/test_simple.py::LdapSearchTestCase::test_unknown_user_search_mode - twisted.internet.error.CannotListenError: Couldn&#x27;t listen on any:0: [Errno ...
======================== 14 failed, 8 warnings in 2.45s ========================</pre>
