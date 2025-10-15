From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.josepy: 2.1.0 -> 2.2.0
Date: Wed, 15 Oct 2025 01:34:31 +0000
Message-ID: <452029.c3404197300@nixpkgs.nixlore.dev>
In-Reply-To: <452029@nixpkgs.nixlore.dev>
References: <452029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452029#issuecomment-3404197300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452029`
Commit: `6f89f03499b0bec2a4821fed7a52d8f24f0662c9`

---
### `aarch64-darwin`

  :x: 33 packages failed to build:

- certbot (python313Packages.certbot)
- certbot-full
- certbot.dist (python313Packages.certbot.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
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

  :white_check_mark: 12 packages built:

- python312Packages.acme
- python312Packages.acme.dist
- python312Packages.josepy
- python312Packages.josepy.dist
- python312Packages.mozilla-django-oidc
- python312Packages.mozilla-django-oidc.dist
- python313Packages.acme
- python313Packages.acme.dist
- python313Packages.josepy
- python313Packages.josepy.dist
- python313Packages.mozilla-django-oidc
- python313Packages.mozilla-django-oidc.dist

---

Error logs: `aarch64-darwin`

certbot
<pre>            # Wait for exec to fail or succeed; possibly raising an
            # exception (limited in size)
            errpipe_data = bytearray()
            while True:
                part = os.read(errpipe_read, 50000)
                errpipe_data += part
                if not part or len(errpipe_data) &gt; 50000:
                    break
        finally:
            # be sure the FD is closed no matter what
            os.close(errpipe_read)

        if errpipe_data:
            try:
                pid, sts = os.waitpid(self.pid, 0)
                if pid == self.pid:
                    self._handle_exitstatus(sts)
                else:
                    self.returncode = sys.maxsize
            except</pre>

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/7gi10vxid8yihq0xlvf2mpy8il2ffq7k-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-14979-1321696713/source/src/backend/impress/settings.py&quot;, line 915, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-14979-1321696713/source/src/backend/impress/settings.py&quot;, line 930, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

lasuite-meet
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/7gi10vxid8yihq0xlvf2mpy8il2ffq7k-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-14183-1291182285/source/src/backend/meet/settings.py&quot;, line 855, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-14183-1291182285/source/src/backend/meet/settings.py&quot;, line 867, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python312Packages.certbot
<pre>FAILED src/certbot/_internal/tests/plugins/standalone_test.py::ServerManagerTest::test_run_bind_error - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::ServerManagerTest::test_run_idempotent - certbot.errors.StandaloneBindError: Problem binding to port 0: [Errno 1] Op...
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::ServerManagerTest::test_run_stop_http_01 - certbot.errors.StandaloneBindError: Problem binding to port 0: [Errno 1] Op...
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_auth_hint - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_cleanup - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_get_chall_pref - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_more_info - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_perform - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_perform_eacces - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_perform_eaddrinuse_no_retry - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_perform_eaddrinuse_retry - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/standalone_test.py::AuthenticatorTest::test_perform_unexpected_socket_error - PermissionError: [Errno 1] Operation not permitted
FAILED src/certbot/_internal/tests/plugins/webroot_test.py::AuthenticatorTest::test_add_parser_arguments - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_new_key - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_no_flags - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/storage_test.py::RelevantValuesTest::test_with_real_parser - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_no_renewal_with_hooks - AssertionError: Unexpected renewal error:
FAILED src/certbot/_internal/tests/main_test.py::MainTest::test_noninteractive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;sw_vers&#x27;
FAILED src/certbot/_internal/tests/storage_test.py::RenewableCertTests::test_save_successor_maintains_gid - pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;socket.sock...
================= 213 failed, 783 passed, 28 skipped in 42.76s =================</pre>
