From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6Packages.qca: avoid redundent inherit from qt6
Date: Thu, 04 Jun 2026 23:34:57 +0000
Message-ID: <528164.patch.e8c99eb1b96e@nixpkgs.nixlore.dev>
In-Reply-To: <528164@nixpkgs.nixlore.dev>
References: <528164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528164/commits/e8c99eb1b96e7c00ab4c3b559eddf9dcafabd61d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 85e7bc2b9d16..dbcc8f34e8e4 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -94,9 +94,7 @@ makeScopeWithSplicing' {
 
       pyotherside = callPackage ../development/libraries/pyotherside { };
 
-      qca = callPackage ../development/libraries/qca {
-        inherit (qt6) qtbase qt5compat;
-      };
+      qca = callPackage ../development/libraries/qca { };
       qcoro = callPackage ../development/libraries/qcoro { };
       qcustomplot = callPackage ../development/libraries/qcustomplot { };
       qgpgme = callPackage ../development/libraries/qgpgme { };
