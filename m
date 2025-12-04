From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] lomiri.gsettings-qt: Drop romildo from meta.maintainers
Date: Thu, 04 Dec 2025 09:40:36 +0000
Message-ID: <467786.patch.dc0c3966d7c8@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786/commits/dc0c3966d7c8cd938b66457164aef516e047519c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintenance will be taken over by Lomiri team.
---
 pkgs/desktops/lomiri/development/gsettings-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
index 8501c5477cbe..7705ac5e0ba2 100644
--- a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
+++ b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/ubports/core/gsettings-qt";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.romildo ];
+    maintainers = [ ];
   };
 }
