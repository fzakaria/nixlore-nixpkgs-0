From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kontainer: 1.6.2 -> 1.7.0
Date: Wed, 02 Dec 2026 22:12:55 +0000
Message-ID: <596828.patch.033023d6a65f@nixpkgs.nixlore.dev>
In-Reply-To: <596828@nixpkgs.nixlore.dev>
References: <596828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596828/commits/033023d6a65fed1be5ef1b2047283dc390e61bf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kontainer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kontainer/package.nix b/pkgs/by-name/ko/kontainer/package.nix
index ce045010c1d7..78ce1ba621e8 100644
--- a/pkgs/by-name/ko/kontainer/package.nix
+++ b/pkgs/by-name/ko/kontainer/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kontainer";
-  version = "1.6.2";
+  version = "1.7.0";
 
   strictDeps = true;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DenysMb";
     repo = "Kontainer";
     tag = finalAttrs.version;
-    hash = "sha256-K9JXBhfJDHrvaA98f+NgXbozKP4FkYGgrEXGDSSue5Y=";
+    hash = "sha256-a4yrlg60ezhiMyyYFYwrLxgNHDPz6hBt6do0IMW/5QA=";
   };
 
   nativeBuildInputs = [
