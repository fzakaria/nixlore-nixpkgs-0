From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jamulus: 3.11.0 -> 3.12.0
Date: Sun, 03 May 2026 12:34:50 +0000
Message-ID: <516094.patch.a4022ccd6d91@nixpkgs.nixlore.dev>
In-Reply-To: <516094@nixpkgs.nixlore.dev>
References: <516094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516094/commits/a4022ccd6d91918d8432face82a786eb1ae04cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jamulus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jamulus/package.nix b/pkgs/by-name/ja/jamulus/package.nix
index ea5a0d8d943c..a8a7ad3d33a7 100644
--- a/pkgs/by-name/ja/jamulus/package.nix
+++ b/pkgs/by-name/ja/jamulus/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jamulus";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "jamulussoftware";
     repo = "jamulus";
     tag = "r${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-YxXSSVm3n96YzE51cXpWf4z2nQBSguvcEp/kU0a6iBA=";
+    hash = "sha256-GWbk556oggBgh+fX0oKu3hBZ3pU7vTj0ohuNHrN+fks=";
   };
 
   nativeBuildInputs = [
