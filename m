From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nugget-doom: 6.0.1 -> 6.1.0
Date: Sun, 25 Oct 2026 18:07:53 +0000
Message-ID: <578928.patch.776e754581b6@nixpkgs.nixlore.dev>
In-Reply-To: <578928@nixpkgs.nixlore.dev>
References: <578928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578928/commits/776e754581b655eeb91d0b6d2da1f38258738c04
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index a9cb83ca4d9f..5da271096d22 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nugget-doom";
-  version = "6.0.1";
+  version = "6.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MrAlaux";
     repo = "Nugget-Doom";
     tag = "nugget-doom-${finalAttrs.version}";
-    hash = "sha256-m2GGGqRY49Y9hBkPxeUcdEK9JwztOr3fcT3NCPO73Wc=";
+    hash = "sha256-hx5giDJVzlrKElH9qBSLP0qouCP/qxlBtW9y68Hi7FY=";
   };
 
   nativeBuildInputs = [
