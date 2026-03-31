From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] gegl: Switch to openexr v3
Date: Tue, 31 Mar 2026 19:00:27 +0000
Message-ID: <505423.patch.1ba6fc7be0ab@nixpkgs.nixlore.dev>
In-Reply-To: <505423@nixpkgs.nixlore.dev>
References: <505423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505423/commits/1ba6fc7be0ab0d25c06387179b95523f13a3bf14
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openexr v2 has been known-insecure for years.
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4af6dfadfa20..e0fee3efbc89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7167,9 +7167,7 @@ with pkgs;
   gecode_6 = qt5.callPackage ../development/libraries/gecode { };
   gecode = gecode_6;
 
-  gegl = callPackage ../development/libraries/gegl {
-    openexr = openexr_2;
-  };
+  gegl = callPackage ../development/libraries/gegl { };
 
   geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
 
