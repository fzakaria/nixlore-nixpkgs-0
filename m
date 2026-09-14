From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopenjtalk-plus: 0.4.1.post9 -> 0.4.1-post9
Date: Mon, 14 Sep 2026 22:36:22 +0000
Message-ID: <563361.patch.885039c9e760@nixpkgs.nixlore.dev>
In-Reply-To: <563361@nixpkgs.nixlore.dev>
References: <563361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563361/commits/885039c9e760dc26b2bc55a586a2ea1c66b4eedc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenjtalk-plus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
index 87dfc0a4307b..8bf2064a361a 100644
--- a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -19,7 +19,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pyopenjtalk-plus";
-  version = "0.4.1.post9";
+  version = "0.4.1-post9";
   pyproject = true;
 
   src = fetchFromGitHub {
