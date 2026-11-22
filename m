From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: 0.4.0 -> 0.4.1
Date: Sun, 22 Nov 2026 08:19:44 +0000
Message-ID: <591636.patch.4d34f3cf3572@nixpkgs.nixlore.dev>
In-Reply-To: <591636@nixpkgs.nixlore.dev>
References: <591636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591636/commits/4d34f3cf3572d9c4b97387eef08438bf4450414a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
index 8c5659399c66..4f968f777851 100644
--- a/pkgs/by-name/in/influxdb-mcp-server/package.nix
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "influxdb-mcp-server";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "idoru";
     repo = "influxdb-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D3+977YxOinwzTi1x80y0Iz6BpaLnwIMqr20fGTcqQs=";
+    hash = "sha256-iAMTphvC/lLhOWC6j3WhMaxZL9x5RgsLBGNJ3RvD/2c=";
   };
 
-  npmDepsHash = "sha256-drlBbBSwsm3z8/F838Q2mNiEH6KAK9U/hGaMkOu8yAI=";
+  npmDepsHash = "sha256-CLFDfljtmL0dNI/qOzZiooFlr5fF+lHaCy/i+OTjgN8=";
 
   dontNpmBuild = true;
 
