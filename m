From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsForQt5.qca: remove redundent qt5 inheritence
Date: Thu, 04 Jun 2026 23:34:58 +0000
Message-ID: <528164.patch.433ac56be1bd@nixpkgs.nixlore.dev>
In-Reply-To: <528164@nixpkgs.nixlore.dev>
References: <528164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528164/commits/433ac56be1bdc5883ad91efac2fa0beb6ab293ad
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index b6af4b4bcc4e..317806f77aa2 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -124,9 +124,7 @@ makeScopeWithSplicing' {
 
         pyotherside = callPackage ../development/libraries/pyotherside { };
 
-        qca = callPackage ../development/libraries/qca {
-          inherit (libsForQt5) qtbase;
-        };
+        qca = callPackage ../development/libraries/qca { };
         qca-qt5 = self.qca;
 
         qcoro = callPackage ../development/libraries/qcoro { };
