From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] curtail: 1.16.1 -> 1.16.2
Date: Sat, 29 Aug 2026 16:22:06 +0000
Message-ID: <557740.patch.0bc98ea85693@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/0bc98ea856938cd83aab468f6532d615ddf0ab85
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Huluti/Curtail/blob/1.16.2/CHANGELOG.md

diff: https://github.com/Huluti/Curtail/compare/1.16.1...1.16.2
---
 pkgs/by-name/cu/curtail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index b86c9ad5b7c4..3e3afd763167 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -23,14 +23,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "curtail";
-  version = "1.16.1";
+  version = "1.16.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Huluti";
     repo = "Curtail";
     tag = finalAttrs.version;
-    hash = "sha256-vegtuuGyjfr0vJgaGLTkws/BysxHeVod/C9bz8lnJpo=";
+    hash = "sha256-Z4XY2/24FBdvPB3MeT7PPSXprf5HHlL1OdB6rknsL/w=";
   };
 
   nativeBuildInputs = [
