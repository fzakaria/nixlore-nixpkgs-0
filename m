From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: 0.3.0 -> 0.4.0
Date: Sat, 07 Nov 2026 11:57:01 +0000
Message-ID: <584432.patch.ccd5acceeb2d@nixpkgs.nixlore.dev>
In-Reply-To: <584432@nixpkgs.nixlore.dev>
References: <584432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584432/commits/ccd5acceeb2dcf4e0c6a9c52a3ee3aac5979a3f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
index d52010497701..8c5659399c66 100644
--- a/pkgs/by-name/in/influxdb-mcp-server/package.nix
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "influxdb-mcp-server";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "idoru";
     repo = "influxdb-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NhriEWGByyaePcxeRE0+dPxpgYSfRj2Z5FodC956y+E=";
+    hash = "sha256-D3+977YxOinwzTi1x80y0Iz6BpaLnwIMqr20fGTcqQs=";
   };
 
-  npmDepsHash = "sha256-tdHNWu7zCN28OKnCBbnfe/Bb2btFdXYtplAllA6ZpGo=";
+  npmDepsHash = "sha256-drlBbBSwsm3z8/F838Q2mNiEH6KAK9U/hGaMkOu8yAI=";
 
   dontNpmBuild = true;
 
