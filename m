From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betula: 1.8.1 -> 1.9.1
Date: Tue, 17 Nov 2026 04:00:32 +0000
Message-ID: <589305.patch.293cad244922@nixpkgs.nixlore.dev>
In-Reply-To: <589305@nixpkgs.nixlore.dev>
References: <589305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589305/commits/293cad2449223c30530760339c796ff5bb382724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betula/package.nix b/pkgs/by-name/be/betula/package.nix
index 3d0aa191a7f7..57368e385cb1 100644
--- a/pkgs/by-name/be/betula/package.nix
+++ b/pkgs/by-name/be/betula/package.nix
@@ -5,15 +5,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "betula";
-  version = "1.8.1";
+  version = "1.9.1";
 
   src = fetchFromSourcehut {
     owner = "~bouncepaw";
     repo = "betula";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-P7d8qVvZQCkqavgkyJOY5WuwMzg1lURzWKt71XzThpg=";
+    hash = "sha256-Nm9hitAgT04jozHGTAb0kUg2v/vBiafGJ/o4YfgZsmA=";
   };
-  vendorHash = "sha256-HGjaS2Sqsjk/pilt8wtx5Ect8Y8S5638PWEpXCqeZ6w=";
+  vendorHash = "sha256-IsElXsqzWC/9LCV9QCCfHTTi7iDEigNM7NInNj/LmP8=";
 
   env.CGO_ENABLED = 1;
   # These tests use internet, so are failing in Nix build.
