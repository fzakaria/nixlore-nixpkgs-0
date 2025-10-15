From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certbot: 4.1.1 -> 5.1.0
Date: Wed, 15 Oct 2025 02:08:58 +0000
Message-ID: <452033.c3404254806@nixpkgs.nixlore.dev>
In-Reply-To: <452033@nixpkgs.nixlore.dev>
References: <452033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452033#issuecomment-3404254806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452033`
Commit: `6560b2f6cc19d13ba975963c9fb6b53ad95ec177`

---
### `aarch64-darwin`

  :x: 29 packages failed to build:

- certbot (python313Packages.certbot)
- certbot-full
- certbot.dist (python313Packages.certbot.dist)
- python312Packages.certbot
- python312Packages.certbot-dns-google
- python312Packages.certbot-dns-google.dist
- python312Packages.certbot-dns-inwx
- python312Packages.certbot-dns-inwx.dist
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist
- python312Packages.certbot-dns-rfc2136
- python312Packages.certbot-dns-rfc2136.dist
- python312Packages.certbot-dns-route53
- python312Packages.certbot-dns-route53.dist
- python312Packages.certbot-nginx
- python312Packages.certbot-nginx.dist
- python312Packages.certbot.dist
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-google.dist
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-inwx.dist
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-ovh.dist
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-rfc2136.dist
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-route53.dist
- python313Packages.certbot-nginx
- python313Packages.certbot-nginx.dist

  :white_check_mark: 4 packages built:

- python312Packages.acme
- python312Packages.acme.dist
- python313Packages.acme
- python313Packages.acme.dist

---

Error logs: `aarch64-darwin`

certbot
<pre>FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_no_hook_validation - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_plugin_config_restoration - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_skips_recent_certs - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_verb - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_certname - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_configurator - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_nonetype_http01 - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_webroot_map - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_reuse_key - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_reuse_key_no_dry_run - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_with_key - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_with_key_mismatch - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_without_key - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_rollback - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_run_with_csr - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_user_agent - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_version_string_program_name - AssertionError: Output is
FAILED src/certbot/_internal/tests/main_test.py::EnhanceTest::test_enhance_config_call - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::EnhanceTest::test_enhance_noninteractive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
================= 214 failed, 778 passed, 28 skipped in 38.92s =================</pre>

python312Packages.certbot
<pre>FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_plugin_config_restoration - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_skips_recent_certs - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_verb - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_certname - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_configurator - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_nonetype_http01 - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_renew_with_webroot_map - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_reuse_key - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_reuse_key_no_dry_run - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_with_key - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_with_key_mismatch - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_revoke_without_key - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_rollback - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_run_with_csr - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_user_agent - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_version_string_program_name - AssertionError: Output is
FAILED src/certbot/_internal/tests/main_test.py::EnhanceTest::test_enhance_config_call - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::EnhanceTest::test_enhance_noninteractive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
ERROR src/certbot/_internal/tests/display/internal_util_test.py::SeparateListInputTest::test_spaces - pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;socket.sock...
============ 213 failed, 778 passed, 28 skipped, 1 error in 38.61s =============</pre>
