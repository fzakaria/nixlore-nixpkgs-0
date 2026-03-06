From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.py-sr25519-bindings: add `meta.changelog`
Date: Fri, 06 Mar 2026 22:02:44 +0000
Message-ID: <497374.patch.ab0622f8a639@nixpkgs.nixlore.dev>
In-Reply-To: <497374@nixpkgs.nixlore.dev>
References: <497374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497374/commits/ab0622f8a6397e566026d24174df0113d0cd521e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-sr25519-bindings/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index 042e5ec853f2..8aa65b268b23 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -45,6 +45,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for sr25519 library";
     homepage = "https://github.com/polkascan/py-sr25519-bindings";
+    changelog = "https://github.com/JAMdotTech/py-sr25519/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       onny
