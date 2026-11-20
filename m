From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.chardet_5: add maintainer
Date: Fri, 20 Nov 2026 10:27:23 +0000
Message-ID: <590800.patch.0576b2ab6031@nixpkgs.nixlore.dev>
In-Reply-To: <590800@nixpkgs.nixlore.dev>
References: <590800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590800/commits/0576b2ab6031ee05faf143f8a119ab106b57e656
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chardet/5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/chardet/5.nix b/pkgs/development/python-modules/chardet/5.nix
index 1fd7dfbd5c03..1477268e1d79 100644
--- a/pkgs/development/python-modules/chardet/5.nix
+++ b/pkgs/development/python-modules/chardet/5.nix
@@ -37,6 +37,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "chardetect";
     homepage = "https://github.com/chardet/chardet";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ cktiel ];
   };
 })
