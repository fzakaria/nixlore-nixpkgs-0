From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.mapbox-gl-qml: init at 3.2.2
Date: Sat, 25 Jul 2026 00:19:53 +0000
Message-ID: <545444.patch.c41b9017a02b@nixpkgs.nixlore.dev>
In-Reply-To: <545444@nixpkgs.nixlore.dev>
References: <545444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545444/commits/c41b9017a02bc50d463540768eaab3f8bb67a6bc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 9b63e9cfb403..8528b0086dc5 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -89,6 +89,8 @@ makeScopeWithSplicing' {
       libquotient = callPackage ../development/libraries/libquotient { };
       mlt = callPackage ../by-name/ml/mlt/package.nix { };
 
+      mapbox-gl-qml = callPackage ../development/libraries/mapbox-gl-qml { };
+
       maplibre-native-qt = callPackage ../development/libraries/maplibre-native-qt { };
 
       pyotherside = callPackage ../development/libraries/pyotherside { };
