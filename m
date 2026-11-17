From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bup: 0.34 -> 0.34.1
Date: Tue, 17 Nov 2026 13:25:08 +0000
Message-ID: <589511.patch.ab039052d6a1@nixpkgs.nixlore.dev>
In-Reply-To: <589511@nixpkgs.nixlore.dev>
References: <589511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589511/commits/ab039052d6a150b0bf230360b3f526eb44f38490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bup/package.nix b/pkgs/by-name/bu/bup/package.nix
index 01e0b8d5dfeb..e6cd74b60fa6 100644
--- a/pkgs/by-name/bu/bup/package.nix
+++ b/pkgs/by-name/bu/bup/package.nix
@@ -15,7 +15,7 @@
 assert par2Support -> par2cmdline != null;
 
 let
-  version = "0.34";
+  version = "0.34.1";
 
   pythonDeps =
     with python3.pkgs;
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     repo = "bup";
     owner = "bup";
     tag = version;
-    hash = "sha256-5JCYhYIUMSho+nWKUbf5v/jxgbtOYa5IQXJvDToScdY=";
+    hash = "sha256-yC+d0U5qmnlEM48L6/BpzFesz19YxObKAEPKz/FCppY=";
   };
 
   buildInputs = [
