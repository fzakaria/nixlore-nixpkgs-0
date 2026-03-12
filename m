From: "Guilherme" <guilherme.prokisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] see-cat: 0.8.1 -> 0.9.0
Date: Thu, 12 Mar 2026 20:33:58 +0000
Message-ID: <499367.patch.d77f242d9af2@nixpkgs.nixlore.dev>
In-Reply-To: <499367@nixpkgs.nixlore.dev>
References: <499367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499367/commits/d77f242d9af2d57260fe4962c8b879d441f4b59d
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/see-cat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
index 809e57b735d2..7f93467821c5 100644
--- a/pkgs/by-name/se/see-cat/package.nix
+++ b/pkgs/by-name/se/see-cat/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "see-cat";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "guilhermeprokisch";
     repo = "see";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VCUrPCaG2fKp9vpFLzNLcfCBu2NiwdY2+bo1pd7anZY=";
+    hash = "sha256-Ej8lk9btUcIhhgpSmnHo2n33wQtyEkmuWVFoahYgAaI=";
   };
 
-  cargoHash = "sha256-Yw6zRvwT+y3CFb6WwKBiMSWz8igLQ7JmyGalHdRDGL0=";
+  cargoHash = "sha256-gADA6Ioxz8YM/SRYsT+43bKNS2Ov1XtTElDr7vx8T14=";
 
   nativeBuildInputs = [
     pkg-config
