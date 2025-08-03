From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] [mobile] Fix link
Date: Sun, 03 Aug 2025 13:21:35 +0000
Message-ID: <430636.patch.55c139dabc2a@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/55c139dabc2ae68931559d766e3087cd90c182c0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to name calamaresui -- viewmodules get that
automatically -- and if it *did* need to be named, it would
be Calamares::calamaresui
---
 .../src/modules/mobile/CMakeLists.txt                           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
index 447ab958b69c..5e06aadd0275 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/CMakeLists.txt
@@ -15,7 +15,5 @@ calamares_add_plugin( mobile
         UsersJob.h
     RESOURCES
         mobile.qrc
-    LINK_PRIVATE_LIBRARIES
-        calamaresui
     SHARED_LIB
 )
