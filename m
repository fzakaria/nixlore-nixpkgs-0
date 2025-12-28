From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] gnumake: adopt
Date: Sun, 28 Dec 2025 15:08:35 +0000
Message-ID: <474817.patch.8bf1d45e277c@nixpkgs.nixlore.dev>
In-Reply-To: <474817@nixpkgs.nixlore.dev>
References: <474817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474817/commits/8bf1d45e277c6a172b79b73fc5c1904cfca08145
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c63c1dc3a873aac26a16d6acabe13f2067439fb)
---
 pkgs/development/tools/build-managers/gnumake/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index a89b5bb22e49..277f9be89d16 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -77,9 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
       to build and install the program.
     '';
     homepage = "https://www.gnu.org/software/make/";
-
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mdaniels5757 ];
     mainProgram = "make";
     platforms = lib.platforms.all;
   };
