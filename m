From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pluginbase: update meta
Date: Wed, 08 Oct 2025 09:25:39 +0000
Message-ID: <449836.patch.b15253158656@nixpkgs.nixlore.dev>
In-Reply-To: <449836@nixpkgs.nixlore.dev>
References: <449836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449836/commits/b15253158656cdfb04e4a1e9abcfd64e98f09e18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluginbase/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pluginbase/default.nix b/pkgs/development/python-modules/pluginbase/default.nix
index cc330ac93f9b..b699870656b9 100644
--- a/pkgs/development/python-modules/pluginbase/default.nix
+++ b/pkgs/development/python-modules/pluginbase/default.nix
@@ -22,10 +22,11 @@ buildPythonPackage rec {
     PYTHONPATH=.. pytest
   '';
 
-  meta = with lib; {
+  meta = {
+    description = "Support library for building plugins systems in Python";
     homepage = "https://github.com/mitsuhiko/pluginbase";
-    description = "Support library for building plugins sytems in Python";
-    license = licenses.bsd3;
-    platforms = platforms.all;
+    changelog = "https://github.com/mitsuhiko/pluginbase/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
   };
 }
