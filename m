From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gnupg: 0.5.6 -> 0.5.7
Date: Wed, 14 Oct 2026 22:39:09 +0000
Message-ID: <574137.c6180087997@nixpkgs.nixlore.dev>
In-Reply-To: <574137@nixpkgs.nixlore.dev>
References: <574137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574137#issuecomment-6180087997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574137`
Commit: `5d69a3d224c604c48e9bf408a9d1ce87298f79c7`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- irrd

  ✅ 34 packages built:

- blocksat-cli
- hash-slinger
- iceshelf
- basicswap
- inventree
- notus-scanner
- cve-bin-tool
- oauth2ms
- ospd-openvas
- pass2csv
- onionshare-gui
- proton-vpn
- proton-vpn-cli
- python313Packages.django-dbbackup
- python313Packages.limnoria
- python313Packages.blocksat-cli
- python313Packages.notus-scanner
- python313Packages.proton-core
- python313Packages.proton-keyring-linux
- python313Packages.proton-client
- python313Packages.proton-vpn-api-core
- python313Packages.python-gnupg
- python314Packages.blocksat-cli
- python314Packages.django-dbbackup
- python314Packages.limnoria
- python314Packages.notus-scanner
- python314Packages.proton-client
- python314Packages.proton-core
- python314Packages.proton-keyring-linux
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python314Packages.python-gnupg
- python313Packages.proton-vpn-daemon
- paperless-ngx

---

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 122 warnings in 243.80s (0:04:03) ===========
stopping postgresql
2026-10-14 22:13:28.156 UTC [1247] LOG:  received fast shutdown request
waiting for server to shut down....2026-10-14 22:13:28.159 UTC [1247] LOG:  aborting any active transactions
2026-10-14 22:13:28.165 UTC [1247] LOG:  background worker &quot;logical replication launcher&quot; (PID 1256) exited with exit code 1
2026-10-14 22:13:28.166 UTC [1251] LOG:  shutting down
2026-10-14 22:13:28.168 UTC [1251] LOG:  checkpoint starting: shutdown immediate
.2026-10-14 22:13:29.247 UTC [1251] LOG:  checkpoint complete: wrote 323 buffers (2.0%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.010 s, sync=0.453 s, total=1.082 s; sync files=23249, longest=0.009 s, average=0.001 s; distance=23480 kB, estimate=23480 kB; lsn=0/3299680, redo lsn=0/3299680
2026-10-14 22:13:29.273 UTC [1247] LOG:  database system is shut down
 done
server stopped</pre>
