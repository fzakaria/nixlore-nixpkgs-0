From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] shc: fix homepage
Date: Sat, 26 Sep 2026 10:20:38 +0000
Message-ID: <567133.patch.4cfecdc2ec86@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/4cfecdc2ec866cf43441d91b37b32794413b0fd8
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shc/package.nix b/pkgs/by-name/sh/shc/package.nix
index bc2c656e4911..fb4149e86cda 100644
--- a/pkgs/by-name/sh/shc/package.nix
+++ b/pkgs/by-name/sh/shc/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    homepage = "https://neurobin.org/projects/softwares/unix/shc/";
+    homepage = "https://github.com/neurobin/shc";
     description = "Shell Script Compiler";
     mainProgram = "shc";
     platforms = lib.platforms.all;
