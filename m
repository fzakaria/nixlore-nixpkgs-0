From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshcentral: adopt package, add changelog
Date: Thu, 12 Nov 2026 16:08:43 +0000
Message-ID: <587256.patch.6510c4713a8b@nixpkgs.nixlore.dev>
In-Reply-To: <587256@nixpkgs.nixlore.dev>
References: <587256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587256/commits/6510c4713a8b7c82b81eebe17400334581a39a76
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshcentral/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
index 87c46d25af2d..486572052d15 100644
--- a/pkgs/by-name/me/meshcentral/package.nix
+++ b/pkgs/by-name/me/meshcentral/package.nix
@@ -52,7 +52,8 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Computer management web app";
     homepage = "https://meshcentral.com/";
-    maintainers = [ ];
+    changelog = "https://github.com/Ylianst/MeshCentral/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ samirbgno ];
     license = lib.licenses.asl20;
     mainProgram = "meshcentral";
   };
