From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] hamster: fix homepage
Date: Fri, 25 Sep 2026 22:34:03 +0000
Message-ID: <566991.patch.c4af73364bb5@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/c4af73364bb5594deb5c6f0c741e9afa2a74da82
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hamster/package.nix b/pkgs/by-name/ha/hamster/package.nix
index 537356bf9f5d..66f4fdbba5ea 100644
--- a/pkgs/by-name/ha/hamster/package.nix
+++ b/pkgs/by-name/ha/hamster/package.nix
@@ -68,7 +68,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Time tracking application";
     mainProgram = "hamster";
-    homepage = "http://projecthamster.org/";
+    homepage = "https://github.com/projecthamster/hamster";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.fabianhauser ];
