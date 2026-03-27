From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.manifestoo-core: add changelog location
Date: Fri, 27 Mar 2026 07:50:23 +0000
Message-ID: <503976.patch.2d4cd5a04f51@nixpkgs.nixlore.dev>
In-Reply-To: <503976@nixpkgs.nixlore.dev>
References: <503976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503976/commits/2d4cd5a04f51eea41492ca52657e57c6fe2f7611
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manifestoo-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/manifestoo-core/default.nix b/pkgs/development/python-modules/manifestoo-core/default.nix
index 1235fef6fb30..315af077c71b 100644
--- a/pkgs/development/python-modules/manifestoo-core/default.nix
+++ b/pkgs/development/python-modules/manifestoo-core/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/acsone/manifestoo-core/blob/v${version}/HISTORY.rst";
     description = "Library to reason about Odoo addons manifests";
     homepage = "https://github.com/acsone/manifestoo-core";
     license = lib.licenses.lgpl3Only;
