From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.servestatic: 4.3.4 -> 4.5.1
Date: Sun, 11 Oct 2026 15:16:30 +0000
Message-ID: <572849.patch.ab467f4fb225@nixpkgs.nixlore.dev>
In-Reply-To: <572849@nixpkgs.nixlore.dev>
References: <572849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572849/commits/ab467f4fb2255a5bc9d5023fdc6b07488a77507f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/servestatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/servestatic/default.nix b/pkgs/development/python-modules/servestatic/default.nix
index 88af4f756bab..0a250f5e0b80 100644
--- a/pkgs/development/python-modules/servestatic/default.nix
+++ b/pkgs/development/python-modules/servestatic/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "servestatic";
-  version = "4.3.4";
+  version = "4.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Archmonger";
     repo = "ServeStatic";
     tag = "${finalAttrs.version}";
-    hash = "sha256-zm6wR+LZkmdooB9lXY8EVAhatd2eRMmBtHpV6Z7+Ey0=";
+    hash = "sha256-iXz9T+h/0XtUJ713lgAJsR+r3BT4Kkms1218uf8YCDg=";
   };
 
   build-system = [ hatchling ];
