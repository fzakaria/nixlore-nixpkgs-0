From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Zabbix: Make default zabbix version 7.4
Date: Thu, 17 Sep 2026 21:18:45 +0000
Message-ID: <564345.patch.183714491083@nixpkgs.nixlore.dev>
In-Reply-To: <564345@nixpkgs.nixlore.dev>
References: <564345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564345/commits/18371449108388f6d79a9cf0ae8560845909ca85
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Zabbix 6.0 being in limited support (source:
https://www.zabbix.com/life_cycle_and_release_policy)
and currently being incompatible with the PHP that ships with nixpkgs,
we should look into replacing it with a newer version that works OOTB,
as well as receives full support from upstream.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..6efc838a8243 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7550,7 +7550,7 @@ with pkgs;
   zabbix70 = recurseIntoAttrs (zabbixFor "v70");
   zabbix60 = recurseIntoAttrs (zabbixFor "v60");
 
-  zabbix = zabbix60;
+  zabbix = zabbix74;
 
   ### OS-SPECIFIC
 
