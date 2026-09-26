From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hiredis: 3.4.1 -> 3.4.2
Date: Sat, 26 Sep 2026 15:16:45 +0000
Message-ID: <566596.c5847394734@nixpkgs.nixlore.dev>
In-Reply-To: <566596@nixpkgs.nixlore.dev>
References: <566596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566596#issuecomment-5847394734
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566596`
Commit: `8e0068e56f64462bf7774287dd819c1220eb87fe`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- irrd

  ✅ 71 packages built:

- matrix-synapse-unwrapped
- matrix-synapse
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- mailmanPackages.hyperkitty
- mailman-web
- inventree
- lasuite-drive
- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-security
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-contract
- lasuite-meet
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- python314Packages.aioredis
- python314Packages.django-q2
- python314Packages.django-ratelimit
- python314Packages.django-redis
- python313Packages.hiredis
- python314Packages.django-structlog
- python314Packages.dockerflow
- peering-manager
- netboxPlugins.netbox-documents
- python314Packages.hiredis
- python313Packages.aioredis
- python314Packages.python-redis-lock
- python314Packages.redis-om
- python314Packages.gptcache
- lasuite-docs
- python314Packages.docling-jobkit
- docling-serve
- python314Packages.docling-serve
- python314Packages.lacuscore
- lacus
- python313Packages.django-redis
- python313Packages.django-ratelimit
- python313Packages.python-redis-lock
- python313Packages.dockerflow
- python313Packages.redis-om
- python313Packages.gptcache
- python313Packages.django-q2
- pretix
- weblate
- python313Packages.lacuscore
- python313Packages.django-structlog
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- paperless-ngx
- open-webui
- mobsf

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
========== 130 failed, 659 passed, 122 warnings in 103.94s (0:01:43) ===========
stopping postgresql
waiting for server to shut down....2026-09-25 17:16:12.873 UTC [1246] LOG:  received fast shutdown request
2026-09-25 17:16:12.873 UTC [1246] LOG:  aborting any active transactions
2026-09-25 17:16:12.874 UTC [1246] LOG:  background worker &quot;logical replication launcher&quot; (PID 1255) exited with exit code 1
2026-09-25 17:16:12.875 UTC [1250] LOG:  shutting down
2026-09-25 17:16:12.875 UTC [1250] LOG:  checkpoint starting: shutdown immediate
2026-09-25 17:16:13.756 UTC [1250] LOG:  checkpoint complete: wrote 362 buffers (2.2%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.005 s, sync=0.094 s, total=0.881 s; sync files=23249, longest=0.001 s, average=0.001 s; distance=23223 kB, estimate=23223 kB; lsn=0/32592A8, redo lsn=0/32592A8
2026-09-25 17:16:13.765 UTC [1246] LOG:  database system is shut down
 done
server stopped</pre>

---
[![](https://hydra-banner.harinn.dev/build/346369935)](https://hydra.nixos.org/build/346369935)
