From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] python3Packages.attrdict: fix changelog
Date: Sun, 03 May 2026 09:51:07 +0000
Message-ID: <516067.patch.6ab9397d2dce@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/6ab9397d2dce110922ca5d597f941cd4ac115a1d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current release is untagged
---
 pkgs/development/python-modules/attrdict/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/attrdict/default.nix b/pkgs/development/python-modules/attrdict/default.nix
index a19316ac5b3f..e43233cc3150 100644
--- a/pkgs/development/python-modules/attrdict/default.nix
+++ b/pkgs/development/python-modules/attrdict/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Dict with attribute-style access";
     homepage = "https://github.com/bcj/AttrDict";
-    changelog = "https://github.com/bcj/AttrDict/releases/tag/v${version}";
+    changelog = "https://github.com/bcj/AttrDict/blob/master/CHANGES.txt";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
