From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: 3.9.1 -> 3.9.3
Date: Sun, 29 Nov 2026 11:24:49 +0000
Message-ID: <594989.patch.3f1988901875@nixpkgs.nixlore.dev>
In-Reply-To: <594989@nixpkgs.nixlore.dev>
References: <594989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594989/commits/3f198890187588dc98e54e95572900db4298b445
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valhalla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index 559dc1e6725f..9abc121cd576 100644
--- a/pkgs/by-name/va/valhalla/package.nix
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valhalla";
-  version = "3.9.1";
+  version = "3.9.3";
 
   src = fetchFromGitHub {
     owner = "valhalla";
     repo = "valhalla";
     tag = finalAttrs.version;
-    hash = "sha256-qgp4lkZ414fe5/X88e8po3ynygcoUN3UM+R1hbz00WY=";
+    hash = "sha256-lrt1dDAOUkHstmc+PlF2zhy+AEAtmr57Vvj+9w1mXU8=";
     fetchSubmodules = true;
   };
 
