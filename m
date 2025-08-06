From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2: don't claim one can create .ini files "via the web interface"
Date: Wed, 06 Aug 2025 14:33:19 +0000
Message-ID: <431469.patch.f01307bbc22d@nixpkgs.nixlore.dev>
In-Reply-To: <431469@nixpkgs.nixlore.dev>
References: <431469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431469/commits/f01307bbc22d1f1f0b34298f85838a1f30761890
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, /etc/icingaweb2 is read-only.
---
 .../services/web-apps/icingaweb2/icingaweb2.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
index 880ae5f55994..8b6cb21eb93b 100644
--- a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
+++ b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
@@ -75,7 +75,7 @@ in
       description = ''
         Name-package attrset of Icingaweb 2 modules packages to enable.
 
-        If you enable modules manually (e.g. via the web ui), they will not be touched.
+        If you enable modules manually, they will not be touched.
       '';
     };
 
@@ -98,7 +98,7 @@ in
         If you don't set global.module_path, the module will take care of it.
 
         If the value is null, no config.ini is created and you can
-        modify it manually (e.g. via the web interface).
+        modify it manually.
         Note that you need to update module_path manually.
       '';
     };
@@ -121,7 +121,7 @@ in
         Will automatically be converted to a .ini file.
 
         If the value is null, no resources.ini is created and you can
-        modify it manually (e.g. via the web interface).
+        modify it manually.
         Note that if you set passwords here, they will go into the nix store.
       '';
     };
@@ -140,7 +140,7 @@ in
         Will automatically be converted to a .ini file.
 
         If the value is null, no authentication.ini is created and you can
-        modify it manually (e.g. via the web interface).
+        modify it manually.
       '';
     };
 
@@ -158,7 +158,7 @@ in
         Will automatically be converted to a .ini file.
 
         If the value is null, no groups.ini is created and you can
-        modify it manually (e.g. via the web interface).
+        modify it manually.
       '';
     };
 
@@ -176,7 +176,7 @@ in
         Will automatically be converted to a .ini file.
 
         If the value is null, no roles.ini is created and you can
-        modify it manually (e.g. via the web interface).
+        modify it manually.
       '';
     };
   };
