From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jose: fix test_incorrect_public_key_hmac_signing
Date: Wed, 22 Oct 2025 03:55:03 +0000
Message-ID: <454433.c3430398394@nixpkgs.nixlore.dev>
In-Reply-To: <454433@nixpkgs.nixlore.dev>
References: <454433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454433#issuecomment-3430398394
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454433`
Commit: `01bc8ac5b9e4000a7aeea26e731330c896280bc9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_2

  :x: 17 packages failed to build:

- kmymoney
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- swh
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 80 packages built:

- gimme-aws-creds
- gimme-aws-creds.dist
- home-assistant-component-tests.overkiz
- home-assistant-custom-components.auth_oidc
- localstack
- localstack.dist
- netbox (netbox_4_3)
- open-webui
- open-webui.dist
- pyfa
- python312Packages.localstack-ext
- python312Packages.localstack-ext.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.okta
- python312Packages.okta.dist
- python312Packages.pyoverkiz
- python312Packages.pyoverkiz.dist
- python312Packages.python-jose
- python312Packages.python-jose.dist
- python312Packages.social-auth-core
- python312Packages.social-auth-core.dist
- python312Packages.warrant
- python312Packages.warrant-lite
- python312Packages.warrant-lite.dist
- python312Packages.warrant.dist
- python312Packages.woob
- python312Packages.woob.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.okta
- python313Packages.okta.dist
- python313Packages.pyoverkiz
- python313Packages.pyoverkiz.dist
- python313Packages.python-jose
- python313Packages.python-jose.dist
- python313Packages.social-auth-core
- python313Packages.social-auth-core.dist
- python313Packages.warrant
- python313Packages.warrant-lite
- python313Packages.warrant-lite.dist
- python313Packages.warrant.dist
- python313Packages.woob
- python313Packages.woob.dist

---

Error logs: `x86_64-linux`

kmymoney
<pre>[ 14%] Built target checkprinting_settings_static
[ 14%] Built target kcm_reportsview_autogen
[ 14%] Automatic MOC for target konlinetasks_sepa
[ 14%] Automatic MOC for target kcm_csvimporter
/build/kmymoney-5.2.1/kmymoney/plugins/sqlcipher/qsql_sqlite.cpp:37:10: fatal error: QtSql/private/qsqlcachedresult_p.h: No such file or directory
   37 | #include &lt;QtSql/private/qsqlcachedresult_p.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/build.make:113: kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/qsql_sqlite.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7043: kmymoney/plugins/sqlcipher/CMakeFiles/qsqlcipher.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 14%] Built target onlinetask_interfaces_autogen
[ 14%] Built target qifimporter_autogen
[ 14%] Built target kcm_csvimporter_autogen
[ 14%] Built target konlinetasks_sepa_autogen
[ 15%] Linking CXX static library ../../../../lib/libwoob_dialogs.a
[ 15%] Built target woob_dialogs
[ 15%] Linking CXX static library ../../../../lib/libwoob_interface.a
[ 15%] Built target woob_interface
make: *** [Makefile:136: all] Error 2</pre>
