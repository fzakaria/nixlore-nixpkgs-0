From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vcmi: 1.6.8 -> 1.7.0
Date: Thu, 25 Dec 2025 04:18:20 +0000
Message-ID: <474005.patch.51a42dc0fdd5@nixpkgs.nixlore.dev>
In-Reply-To: <474005@nixpkgs.nixlore.dev>
References: <474005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474005/commits/51a42dc0fdd58aabae6856419de2fdc6b22563ba
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index b7aa3e7dbdd9..6cbbeaf2cfe4 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -23,18 +23,19 @@
   testers,
   vcmi,
   libsForQt5,
+  libsquish,
+  onnxruntime,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "vcmi";
-  version = "1.6.8";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "vcmi";
     repo = "vcmi";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-k6tkylNXEzU+zzYoFWtx+AkoHQzAwbBxPB2DVevsryw=";
+    hash = "sha256-wwPlsXJd34OYfLdCkCl6PdboEo+9/ZPQWgmSxn88W+k=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     onetbb
     xz
     zlib
+    libsquish
+    onnxruntime
   ];
 
   cmakeFlags = [
