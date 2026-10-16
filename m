From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hiredis: 3.4.2 -> 3.5.0
Date: Fri, 16 Oct 2026 10:56:50 +0000
Message-ID: <574720.r5546815463@nixpkgs.nixlore.dev>
In-Reply-To: <574720@nixpkgs.nixlore.dev>
References: <574720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574720#pullrequestreview-5546815463
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574720`
Commit: `4d91f9ace2890231d4d6b469bd75ebb0ecedc6ee`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- irrd

  ✅ 76 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-unwrapped
- mailman-web
- mailmanPackages.hyperkitty
- inventree
- netbox
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- lacus
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- python313Packages.aioredis
- docling-serve
- lasuite-drive
- lasuite-meet
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-config-backup
- lasuite-docs
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-facts
- python313Packages.hiredis
- python314Packages.aioredis
- python314Packages.django-q2
- python314Packages.django-ratelimit
- python314Packages.django-redis
- python313Packages.django-q2
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-interface-synchronization
- python314Packages.hiredis
- python314Packages.django-structlog
- python314Packages.python-redis-lock
- python314Packages.redis-om
- python313Packages.gptcache
- python313Packages.django-ratelimit
- python313Packages.django-redis
- netboxPlugins.netbox-lists
- python314Packages.gptcache
- python313Packages.dockerflow
- netboxPlugins.netbox-napalm-plugin
- python313Packages.redis-om
- python314Packages.dockerflow
- peering-manager
- python313Packages.python-redis-lock
- pretix
- python313Packages.django-structlog
- mobsf
- python314Packages.lacuscore
- python314Packages.docling-jobkit
- weblate
- python313Packages.lacuscore
- open-webui
- python314Packages.docling-serve
- python313Packages.docling-serve
- python313Packages.docling-jobkit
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
========== 130 failed, 659 passed, 122 warnings in 111.70s (0:01:51) ===========
stopping postgresql
waiting for server to shut down....2026-10-16 10:43:50.262 UTC [1245] LOG:  received fast shutdown request
2026-10-16 10:43:50.262 UTC [1245] LOG:  aborting any active transactions
2026-10-16 10:43:50.263 UTC [1245] LOG:  background worker &quot;logical replication launcher&quot; (PID 1254) exited with exit code 1
2026-10-16 10:43:50.264 UTC [1249] LOG:  shutting down
2026-10-16 10:43:50.264 UTC [1249] LOG:  checkpoint starting: shutdown immediate
2026-10-16 10:43:51.184 UTC [1249] LOG:  checkpoint complete: wrote 372 buffers (2.3%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.007 s, sync=0.093 s, total=0.920 s; sync files=23248, longest=0.001 s, average=0.001 s; distance=23106 kB, estimate=23106 kB; lsn=0/323C110, redo lsn=0/323C110
2026-10-16 10:43:51.197 UTC [1245] LOG:  database system is shut down
 done
server stopped</pre>

[![](https://hydra-banner.harinn.dev/build/349284588)](https://hydra.nixos.org/build/349284588)

Reviewed-by: MiniHarinn <MiniHarinn@users.noreply.github.com>
