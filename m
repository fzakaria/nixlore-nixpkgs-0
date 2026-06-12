From: "pmeinhold" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scipopt-gcg: 4.0.1 -> 4.0.2
Date: Fri, 12 Jun 2026 12:29:45 +0000
Message-ID: <531024.patch.ce6b0a61d619@nixpkgs.nixlore.dev>
In-Reply-To: <531024@nixpkgs.nixlore.dev>
References: <531024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531024/commits/ce6b0a61d6193d591ad697d303edbf17a497dda1
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-gcg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
index d484f66315fe..6664a6cad408 100644
--- a/pkgs/by-name/sc/scipopt-gcg/package.nix
+++ b/pkgs/by-name/sc/scipopt-gcg/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-gcg";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "gcg";
     tag = "v${version}";
-    hash = "sha256-eu7JHtG10/4rzr4xSdoFJjGQ+X5OeWelkEWJOO7QQmE=";
+    hash = "sha256-Nzv4T4R6hxbKCKhpZF4w8N2smYVCmAIXCPaOB4mT+PQ=";
   };
 
   nativeBuildInputs = [
@@ -53,10 +53,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     maintainers = with lib.maintainers; [ pmeinhold ];
-    changelog = "https://gcg.or.rwth-aachen.de/doc-3.5.0/RN${lib.versions.major version}${lib.versions.minor version}.html";
+    changelog = "https://github.com/scipopt/gcg/blob/master/CHANGELOG";
     description = "Branch-and-Price & Column Generation for Everyone";
     license = lib.licenses.lgpl3Plus;
-    homepage = "https://gcg.zib.de";
+    homepage = "https://gcg.or.rwth-aachen.de";
     mainProgram = "gcg";
   };
 }
