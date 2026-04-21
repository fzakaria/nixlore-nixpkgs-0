From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkstat: 3.0.721 -> 3.0.722
Date: Tue, 21 Apr 2026 17:13:27 +0000
Message-ID: <512143.patch.2dc5ad0227c3@nixpkgs.nixlore.dev>
In-Reply-To: <512143@nixpkgs.nixlore.dev>
References: <512143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512143/commits/2dc5ad0227c3d074bfa1dbeb5a7d27d18adbe1ec
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkstat/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkstat/package.nix b/pkgs/by-name/da/darkstat/package.nix
index b907988a7a81..4b62f528da2f 100644
--- a/pkgs/by-name/da/darkstat/package.nix
+++ b/pkgs/by-name/da/darkstat/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkstat";
-  version = "3.0.721";
+  version = "3.0.722";
 
   src = fetchFromGitHub {
     owner = "emikulic";
     repo = "darkstat";
     tag = finalAttrs.version;
-    hash = "sha256-kKj4fCgphoe3lojJfARwpITxQh7E6ehUew9FVEW63uQ=";
+    hash = "sha256-WJjunJx9WjzRky1FL0k25h84Ypv273KXR5qT5YhHmbs=";
   };
 
   patches = [
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/emikulic/darkstat/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = with lib.platforms; unix;
+    maintainers = with lib.maintainers; [ tbutter ];
     mainProgram = "darkstat";
   };
 })
