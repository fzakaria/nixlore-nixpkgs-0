From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: 5.3.1 -> 5.5.2
Date: Mon, 24 Aug 2026 09:55:43 +0000
Message-ID: <556021.patch.23963d3d407c@nixpkgs.nixlore.dev>
In-Reply-To: <556021@nixpkgs.nixlore.dev>
References: <556021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556021/commits/23963d3d407cf85e4a2e543c588bcb5ab03b3434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 0d194a3276ed..7f939141e6ea 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -29,7 +29,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pandora-launcher-unwrapped";
-  version = "5.3.1";
+  version = "5.5.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Moulberry";
     repo = "PandoraLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KjCpHg5n7VWN4OWt6IdxYUCaqC9auMbvolwIGSQ/BVs=";
+    hash = "sha256-mn+ZYSIJajc6gzYSdZUvDrfDouXJWlbSeO7nfjKN4sY=";
   };
 
   # Currently the client id is hardcoded and must be patched like this.
