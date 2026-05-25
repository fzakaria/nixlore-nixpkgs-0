From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind.meta.mainProgram: init
Date: Mon, 25 May 2026 11:21:40 +0000
Message-ID: <523968.patch.4bb8e4bdb522@nixpkgs.nixlore.dev>
In-Reply-To: <523968@nixpkgs.nixlore.dev>
References: <523968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523968/commits/4bb8e4bdb522b174b3ce139cc5dd8f16a4f325c2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 8c3a2ca3db1e..bdef19531e54 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation rec {
     '';
 
     license = lib.licenses.gpl3Plus;
+    mainProgram = "valgrind";
 
     platforms =
       with lib.platforms;
