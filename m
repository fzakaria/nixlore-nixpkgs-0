From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breseq: 0.40.2 -> 0.40.3
Date: Fri, 25 Sep 2026 14:07:16 +0000
Message-ID: <566862.patch.b02f945030e0@nixpkgs.nixlore.dev>
In-Reply-To: <566862@nixpkgs.nixlore.dev>
References: <566862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566862/commits/b02f945030e01bbe55146229529a8e22c29335e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breseq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
index b9f196ea84e9..6a1855c6d588 100644
--- a/pkgs/by-name/br/breseq/package.nix
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "breseq";
-  version = "0.40.2";
+  version = "0.40.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "barricklab";
     repo = "breseq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-txZiyXyhMYXWO5RGrIkqgCS7Dmh34wogKXIfrE3fmms=";
+    hash = "sha256-kdePGNxv02Ac7FSiMaK9FRb9xrpw9W89F8RR2icYtlo=";
   };
 
   buildInputs = [
