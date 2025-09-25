From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godotpcktool: 2.1 -> 2.2
Date: Thu, 25 Sep 2025 09:38:40 +0000
Message-ID: <445991.patch.ba2d729cbcd6@nixpkgs.nixlore.dev>
In-Reply-To: <445991@nixpkgs.nixlore.dev>
References: <445991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445991/commits/ba2d729cbcd6c52d0c81711da7f46e994fb0b773
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godotpcktool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/godotpcktool/package.nix b/pkgs/by-name/go/godotpcktool/package.nix
index 91a94ef596ef..8ca38733ce0f 100644
--- a/pkgs/by-name/go/godotpcktool/package.nix
+++ b/pkgs/by-name/go/godotpcktool/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "godotpcktool";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "hhyyrylainen";
     repo = "GodotPckTool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQ6LypQEz7r04lS4Zmu0EvpV/IYM79pmUlaykVUd+po=";
+    hash = "sha256-H0v432PyKscazR9PN5d+MmYZ8ND497m3RHmWpw16UY4=";
     fetchSubmodules = true;
   };
 
