From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diylc: 6.2.0 -> 6.10.0
Date: Sat, 22 Aug 2026 21:04:51 +0000
Message-ID: <555509.patch.529e93211fd8@nixpkgs.nixlore.dev>
In-Reply-To: <555509@nixpkgs.nixlore.dev>
References: <555509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555509/commits/529e93211fd8305f98540a23564f82ab9925535d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diylc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index e0a669ef5202..0c041207be0b 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diylc";
-  version = "6.2.0";
+  version = "6.10.0";
 
   src = fetchurl {
     url = "https://github.com/bancika/diy-layout-creator/releases/download/v${finalAttrs.version}/diylc-${finalAttrs.version}-universal.zip";
-    hash = "sha256-ZHGsxQJ6NE8YmQyGnHavhxzgp/6J3z/0XY0Duch9boU=";
+    hash = "sha256-YwuA7QFY3+HZOkvHbp/mV2HzBG4iY14qrYFtJ/A+AMY=";
   };
 
   nativeBuildInputs = [
