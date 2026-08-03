From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pygtrie: add meta.changelog
Date: Mon, 03 Aug 2026 21:28:46 +0000
Message-ID: <548942.patch.d2c755332950@nixpkgs.nixlore.dev>
In-Reply-To: <548942@nixpkgs.nixlore.dev>
References: <548942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548942/commits/d2c75533295086699040465495a43d77afd5ab35
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygtrie/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pygtrie/default.nix b/pkgs/development/python-modules/pygtrie/default.nix
index b8fcfb686e90..45b8e3d68d91 100644
--- a/pkgs/development/python-modules/pygtrie/default.nix
+++ b/pkgs/development/python-modules/pygtrie/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/mina86/pygtrie";
     description = "Trie data structure implementation";
+    changelog = "https://github.com/mina86/pygtrie/blob/v${finalAttrs.version}/version-history.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kmein ];
   };
