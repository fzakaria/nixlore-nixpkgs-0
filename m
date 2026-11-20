From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbox: fix build
Date: Fri, 20 Nov 2026 10:07:24 +0000
Message-ID: <590793.patch.d6d645f72e97@nixpkgs.nixlore.dev>
In-Reply-To: <590793@nixpkgs.nixlore.dev>
References: <590793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590793/commits/d6d645f72e972b474d33693e2f8a7844aa6ab4a8
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbox/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
index b748d2a71eef..0d2ce3a2efd6 100644
--- a/pkgs/by-name/bb/bbox/package.nix
+++ b/pkgs/by-name/bb/bbox/package.nix
@@ -44,7 +44,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     # server including all features
-    "--package bbox-server"
+    "--package"
+    "bbox-server"
   ];
 
   cargoTestFlags = [ "--workspace" ];
