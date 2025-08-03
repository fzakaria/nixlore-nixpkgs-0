From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] [mobile] Don't need to list headers as source
Date: Sun, 03 Aug 2025 13:22:26 +0000
Message-ID: <430636.patch.b0639382cf9c@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b0639382cf9c4f4a81f1f8d2d00a94c0fb16ddbf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/CMakeLists.txt                         | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
index 5e06aadd0275..68815e3c1a7d 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
@@ -6,13 +6,9 @@ calamares_add_plugin( mobile
     EXPORT_MACRO PLUGINDLLEXPORT_PRO
     SOURCES
         Config.cpp
-        Config.h
         MobileQmlViewStep.cpp
-        MobileQmlViewStep.h
         PartitionJob.cpp
-        PartitionJob.h
         UsersJob.cpp
-        UsersJob.h
     RESOURCES
         mobile.qrc
     SHARED_LIB
