From: "sgomezsal" <sgomezsalazar7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tcia-utils: remove sgomezsal as maintainer
Date: Tue, 01 Sep 2026 03:36:55 +0000
Message-ID: <558652.patch.6aff29e0b3da@nixpkgs.nixlore.dev>
In-Reply-To: <558652@nixpkgs.nixlore.dev>
References: <558652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558652/commits/6aff29e0b3daef367a1e9eb036d5c47f6e5a088d
X-GitHub-Login: sgomezsal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcia-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
index 71ee5c7821de..1f774381b2ec 100644
--- a/pkgs/development/python-modules/tcia-utils/default.nix
+++ b/pkgs/development/python-modules/tcia-utils/default.nix
@@ -49,6 +49,6 @@ buildPythonPackage (finalAttrs: {
     description = "Python utilities for interacting with The Cancer Imaging Archive (TCIA)";
     homepage = "https://github.com/kirbyju/tcia_utils";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sgomezsal ];
+    maintainers = [ ];
   };
 })
