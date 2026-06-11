From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hue-plus: doCheck
Date: Thu, 11 Jun 2026 09:53:51 +0000
Message-ID: <530676.patch.9d008f892012@nixpkgs.nixlore.dev>
In-Reply-To: <530676@nixpkgs.nixlore.dev>
References: <530676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530676/commits/9d008f892012aafd2391010fe96c94452a3d39c8
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hue-plus/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hu/hue-plus/package.nix b/pkgs/by-name/hu/hue-plus/package.nix
index 9727721575e6..e0e3c2b609e9 100644
--- a/pkgs/by-name/hu/hue-plus/package.nix
+++ b/pkgs/by-name/hu/hue-plus/package.nix
@@ -31,7 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
-  doCheck = false;
   dontWrapQtApps = true;
 
   makeWrapperArgs = [
