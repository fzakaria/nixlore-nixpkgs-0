From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zabbix{60,70,74,80}.plugins.ember-plus: Remove redundant `buildInputs` entry
Date: Thu, 05 Nov 2026 14:49:28 +0000
Message-ID: <583646.patch.9957c8a90ba0@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646/commits/9957c8a90ba050d774c0ab99010ad61db4ec95fb
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix   | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
index 209deb66ab87..23517b8d217e 100644
--- a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchurl,
-  gnumake,
   bash,
   cmake,
 }:
@@ -18,10 +17,6 @@ import ../versions.nix (
       hash = emberPlusHash;
     };
 
-    buildInputs = [
-      gnumake
-    ];
-
     nativeBuildInputs = [
       cmake
     ];
