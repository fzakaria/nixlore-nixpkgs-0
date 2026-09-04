From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] e-imzo-manager: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:48 +0000
Message-ID: <559749.patch.728419cec33d@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/728419cec33d448648f67c89d75e88921b315de4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
index 07764992fc81..62ddf0e055bd 100644
--- a/pkgs/by-name/e-/e-imzo-manager/package.nix
+++ b/pkgs/by-name/e-/e-imzo-manager/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://git.oss.uzinfocom.uz/xinux/e-imzo-manager";
-    mainProgram = "E-IMZO-Manager";
+    mainProgram = "e-imzo-manager";
     description = "GTK application for managing E-IMZO keys";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
