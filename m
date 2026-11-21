From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix60.*: Drop
Date: Sat, 21 Nov 2026 11:47:17 +0000
Message-ID: <591252.patch.e0d137db2206@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252/commits/e0d137db2206ce9f1ce2286e4a771ea688f9ff29
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zabbix 6.0 will be EOL in February 2027, which is in the middle of
26.11.
Therefore it should be dropped before 26.11 (if possible)
---
 pkgs/servers/monitoring/zabbix/versions.nix | 8 --------
 pkgs/top-level/all-packages.nix             | 1 -
 2 files changed, 9 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index cfd82ba08b20..61fd52e4b720 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -15,12 +15,4 @@ generic: {
     mssqlHash = "sha256-KFBQ6Zyt11Zwc9nxPyHBsvCSGenc3T7tKkfJYxbq7Ko=";
     postgresqlHash = "sha256-uD2QNJ1YoPQVac69zWHDi0hHF+7T8PKDi88OKg0hERw=";
   };
-  v60 = generic {
-    version = "6.0.49";
-    hash = "sha256-AiLoioosRKmamGvGy3lRM6My1UuowyeyvGSUoX0WH2s=";
-    emberPlusHash = "sha256-MKHX1ZCKZUOQLoAUdUDujd1ios0Q7flFZixuXVq5eXI=";
-    mongodbHash = "sha256-Il289I5Va+6713GFF1lw/ABcTFopRXJHiWjFgW6roQc=";
-    mssqlHash = "sha256-kvW5uDAZUetbCn0m9Bdw64g7/6ZWIzmCvxpjVDGGxEQ=";
-    postgresqlHash = "sha256-K/nuxo4n9+YpLlLi4GPs62P+uY/DvKF4S+/bv7La2qA=";
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87b3a598acfc..be4d2e25185a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7035,7 +7035,6 @@ with pkgs;
 
   zabbix74 = recurseIntoAttrs (zabbixFor "v74");
   zabbix70 = recurseIntoAttrs (zabbixFor "v70");
-  zabbix60 = recurseIntoAttrs (zabbixFor "v60");
 
   zabbix = zabbix74;
 
