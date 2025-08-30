From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litmus: 0.14 -> 0.17
Date: Sat, 30 Aug 2025 12:44:09 +0000
Message-ID: <438609.patch.473e66193764@nixpkgs.nixlore.dev>
In-Reply-To: <438609@nixpkgs.nixlore.dev>
References: <438609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438609/commits/473e66193764a3f1ad57fcaf039fc8bafe5453b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litmus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litmus/package.nix b/pkgs/by-name/li/litmus/package.nix
index b6cf2f524600..076c4ed83c3d 100644
--- a/pkgs/by-name/li/litmus/package.nix
+++ b/pkgs/by-name/li/litmus/package.nix
@@ -11,7 +11,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.14";
+  version = "0.17";
   pname = "litmus";
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     tag = version;
     # Required for neon m4 macros, bundled neon not used
     fetchSubmodules = true;
-    hash = "sha256-jWz0cnytgn7px3vvB9/ilWBNALQiW5/QvgguM27I3yQ=";
+    hash = "sha256-JsFyZeaUTDCFZtlG8kyycTE14i4U4R6lTTVWLPjKGPU=";
   };
 
   postPatch = ''
