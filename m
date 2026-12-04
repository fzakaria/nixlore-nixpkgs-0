From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: 0.4.1 -> 0.5.0
Date: Fri, 04 Dec 2026 05:50:02 +0000
Message-ID: <597354.patch.acbb0b81628d@nixpkgs.nixlore.dev>
In-Reply-To: <597354@nixpkgs.nixlore.dev>
References: <597354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597354/commits/acbb0b81628d230b9e2ffe20201dcbbe1c1747a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
index 4f968f777851..fc5d61866330 100644
--- a/pkgs/by-name/in/influxdb-mcp-server/package.nix
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "influxdb-mcp-server";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "idoru";
     repo = "influxdb-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iAMTphvC/lLhOWC6j3WhMaxZL9x5RgsLBGNJ3RvD/2c=";
+    hash = "sha256-FGIN5nJToLjeZBCkfCVwvgaFQRN4CMX4PBiahYyRdiE=";
   };
 
-  npmDepsHash = "sha256-CLFDfljtmL0dNI/qOzZiooFlr5fF+lHaCy/i+OTjgN8=";
+  npmDepsHash = "sha256-URhgF0qJodjqfU19PQL2+B2FIFmzt5G+zUg4x74Ncf8=";
 
   dontNpmBuild = true;
 
