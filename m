From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnsight: relax cryptography bound
Date: Sun, 24 May 2026 03:11:11 +0000
Message-ID: <523524.c4527243722@nixpkgs.nixlore.dev>
In-Reply-To: <523524@nixpkgs.nixlore.dev>
References: <523524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523524#issuecomment-4527243722
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523524`
Commit: [`91d887cbe81e5f0bba83ebc27229ef56e84826a4`](https://github.com/NixOS/nixpkgs/commit/91d887cbe81e5f0bba83ebc27229ef56e84826a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91d887cbe81e5f0bba83ebc27229ef56e84826a4..pull/523524/head))
Merge: [`ea1e538a865c0736b7dd4e592d65bae427a70cb4`](https://github.com/NixOS/nixpkgs/commit/ea1e538a865c0736b7dd4e592d65bae427a70cb4)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26350210983

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- dnsight
- dnsight.dist
- python313Packages.dnsight
- python313Packages.dnsight.dist
- python314Packages.dnsight
- python314Packages.dnsight.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- dnsight
- dnsight.dist
- python313Packages.dnsight
- python313Packages.dnsight.dist
- python314Packages.dnsight
- python314Packages.dnsight.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dnsight
- dnsight.dist
- python313Packages.dnsight
- python313Packages.dnsight.dist
- python314Packages.dnsight
- python314Packages.dnsight.dist

---

Error logs: `x86_64-darwin`

dnsight
<pre>FAILED tests/test_structured_logging.py::TestAuditRunLogging::test_dns_debug_query_logged - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/test_structured_logging.py::TestOrchestratorErrorLogging::test_check_exception_logs_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_creates_async_resolver - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_returns_same_instance - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_reset_clears - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_default - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_with_nameservers - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
================ 45 failed, 622 passed, 9 deselected in 13.74s =================</pre>

python314Packages.dnsight
<pre>FAILED tests/test_structured_logging.py::TestAuditRunLogging::test_dns_debug_query_logged - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/test_structured_logging.py::TestOrchestratorErrorLogging::test_check_exception_logs_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_creates_async_resolver - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_returns_same_instance - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_reset_clears - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_default - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_with_nameservers - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
================ 45 failed, 622 passed, 9 deselected in 15.56s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dnsight
- dnsight.dist
- python313Packages.dnsight
- python313Packages.dnsight.dist
- python314Packages.dnsight
- python314Packages.dnsight.dist

---

Error logs: `aarch64-darwin`

dnsight
<pre>FAILED tests/test_structured_logging.py::TestAuditRunLogging::test_dns_debug_query_logged - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/test_structured_logging.py::TestOrchestratorErrorLogging::test_check_exception_logs_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_creates_async_resolver - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_returns_same_instance - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_reset_clears - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_default - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_with_nameservers - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
================ 45 failed, 622 passed, 9 deselected in 20.88s =================</pre>

python313Packages.dnsight
<pre>FAILED tests/test_structured_logging.py::TestAuditRunLogging::test_dns_debug_query_logged - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/test_structured_logging.py::TestOrchestratorErrorLogging::test_check_exception_logs_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_creates_async_resolver - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_returns_same_instance - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_reset_clears - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_default - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_with_nameservers - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
================ 45 failed, 622 passed, 9 deselected in 20.47s =================</pre>

python314Packages.dnsight
<pre>FAILED tests/test_structured_logging.py::TestAuditRunLogging::test_dns_debug_query_logged - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/test_structured_logging.py::TestOrchestratorErrorLogging::test_check_exception_logs_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_creates_async_resolver - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_get_returns_same_instance - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestSingleton::test_reset_clears - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_default - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_constructor_with_nameservers - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_txt_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_mx_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_caa_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ns_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_ds_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_success - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
FAILED tests/utils/test_dns.py::TestAsyncDNSResolver::test_resolve_dnskey_error - dns.resolver.NoResolverConfiguration: cannot open /etc/resolv.conf
================ 45 failed, 622 passed, 9 deselected in 21.03s =================</pre>
