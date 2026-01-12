From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] fonttosfnt: 1.2.4 -> 1.2.5
Date: Mon, 12 Jan 2026 08:42:40 +0000
Message-ID: <479285.patch.d34b0bc642e2@nixpkgs.nixlore.dev>
In-Reply-To: <479285@nixpkgs.nixlore.dev>
References: <479285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479285/commits/d34b0bc642e2d70658753f1023327d2ba3b4bdb0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fonttosfnt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fonttosfnt/package.nix b/pkgs/by-name/fo/fonttosfnt/package.nix
index f7228391f4f9..10176a54726b 100644
--- a/pkgs/by-name/fo/fonttosfnt/package.nix
+++ b/pkgs/by-name/fo/fonttosfnt/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fonttosfnt";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "fonttosfnt";
     tag = "fonttosfnt-${finalAttrs.version}";
-    hash = "sha256-DPPouSLsPurJ7fscxraF9HEYENbuCvZcxZ44bBY7ytU=";
+    hash = "sha256-W516e6ChCyvyjW4AT5DKzg12s+up0fO5UMDedAcO68o=";
   };
 
   strictDeps = true;
