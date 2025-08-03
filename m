From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] psitransfer: add meta.changelog
Date: Sun, 03 Aug 2025 21:14:35 +0000
Message-ID: <430761.patch.c2ec0664dbf5@nixpkgs.nixlore.dev>
In-Reply-To: <430761@nixpkgs.nixlore.dev>
References: <430761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430761/commits/c2ec0664dbf5e57b54fbeaebb8bb31668e9b2f09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c87822031ad4f559a816b2f8d301bea83b345b7b)
---
 pkgs/by-name/ps/psitransfer/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index b8aa9b669c93..3d2acae9149c 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -49,8 +49,9 @@ buildNpmPackage (finalAttrs: {
   dontBuild = true;
 
   meta = {
-    homepage = "https://github.com/psi-4ward/psitransfer";
     description = "Simple open source self-hosted file sharing solution";
+    homepage = "https://github.com/psi-4ward/psitransfer";
+    changelog = "https://github.com/psi-4ward/psitransfer/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ hyshka ];
     mainProgram = "psitransfer";
