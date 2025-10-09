From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cutechess: add maintainer iedame
Date: Thu, 09 Oct 2025 10:43:54 +0000
Message-ID: <450242.patch.4c9f9968a58d@nixpkgs.nixlore.dev>
In-Reply-To: <450242@nixpkgs.nixlore.dev>
References: <450242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450242/commits/4c9f9968a58da29160beb46db7ba800e0b19b3d4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutechess/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cutechess/package.nix b/pkgs/by-name/cu/cutechess/package.nix
index 01156db18db4..cac459a1656d 100644
--- a/pkgs/by-name/cu/cutechess/package.nix
+++ b/pkgs/by-name/cu/cutechess/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GUI, CLI, and library for playing chess";
     homepage = "https://cutechess.com/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = with lib.platforms; (linux ++ windows);
     mainProgram = "cutechess";
   };
