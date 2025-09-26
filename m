From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-stac: 0.11.2 -> 0.12.0
Date: Fri, 26 Sep 2025 15:44:48 +0000
Message-ID: <446381.patch.b6020b39c6d3@nixpkgs.nixlore.dev>
In-Reply-To: <446381@nixpkgs.nixlore.dev>
References: <446381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446381/commits/b6020b39c6d3ff98e37ba76256e156c27e0af4ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-stac/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rio-stac/default.nix b/pkgs/development/python-modules/rio-stac/default.nix
index 2bf3e4cd29bb..e2ebdf378a36 100644
--- a/pkgs/development/python-modules/rio-stac/default.nix
+++ b/pkgs/development/python-modules/rio-stac/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "rio-stac";
-  version = "0.11.2";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "developmentseed";
     repo = "rio-stac";
     tag = version;
-    hash = "sha256-N7P1kuUwT1r6eAx4TGbu3YmskvfR8N5GYrHqtpjab1Y=";
+    hash = "sha256-ynpyRYKHHvyoVFU/BgnHPrvRzixXNNw9oOQiOKxSjiI=";
   };
 
   build-system = [ flit ];
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   meta = {
     description = "Create STAC Items from raster datasets";
     homepage = "https://github.com/developmentseed/rio-stac";
-    changelog = "https://github.com/developmentseed/rio-stac/tag/${src.tag}";
+    changelog = "https://github.com/developmentseed/rio-stac/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ daspk04 ];
   };
