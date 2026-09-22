From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioptdevices: 2026.7.1 -> 2026.07.1
Date: Tue, 22 Sep 2026 03:40:34 +0000
Message-ID: <565713.patch.ab9c9b486129@nixpkgs.nixlore.dev>
In-Reply-To: <565713@nixpkgs.nixlore.dev>
References: <565713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565713/commits/ab9c9b486129cc607abaad10c13cc866112f13cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioptdevices/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
index a26c8660525d..6789e382200b 100644
--- a/pkgs/development/python-modules/aioptdevices/default.nix
+++ b/pkgs/development/python-modules/aioptdevices/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioptdevices";
-  version = "2026.7.1";
+  version = "2026.07.1";
   pyproject = true;
 
   src = fetchFromGitHub {
