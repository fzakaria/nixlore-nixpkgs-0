From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tux-manager: 1.0.8 -> 1.1.0
Date: Sat, 14 Nov 2026 14:44:57 +0000
Message-ID: <588211.patch.b2a024aba3e8@nixpkgs.nixlore.dev>
In-Reply-To: <588211@nixpkgs.nixlore.dev>
References: <588211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588211/commits/b2a024aba3e8900933b051ffdf2c3118e522f2df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tux-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
index 8d9a59576b42..ed78200250c2 100644
--- a/pkgs/by-name/tu/tux-manager/package.nix
+++ b/pkgs/by-name/tu/tux-manager/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tux-manager";
-  version = "1.0.8";
+  version = "1.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "benapetr";
     repo = "TuxManager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l59z4YcXzpXddxbDQhZvQ1QGsXTr2/e7DzPdttsawoc=";
+    hash = "sha256-8YxwoBYjr4KoK3Ri8VJ3vLf84Voyt8UwhBRfL4us8rY=";
   };
 
   nativeBuildInputs = with qt6; [
