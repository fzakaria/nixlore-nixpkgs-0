From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.migen: update homepage url
Date: Tue, 27 Oct 2026 14:40:02 +0000
Message-ID: <579678.patch.2f32a81ab797@nixpkgs.nixlore.dev>
In-Reply-To: <579678@nixpkgs.nixlore.dev>
References: <579678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579678/commits/2f32a81ab797ea3b4705f06e55e6683f8b7210db
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when clicking on the old url we are redirected to this new url
---
 pkgs/development/python-modules/migen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 78ec121dc6ad..a2ffb420450d 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python toolbox for building complex digital hardware";
-    homepage = "https://m-labs.hk/migen";
+    homepage = "https://m-labs.hk/misc/migen";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ evanwporter ];
   };
