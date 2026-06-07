From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.easyprocess: enable __structuredAttrs
Date: Sun, 07 Jun 2026 16:09:25 +0000
Message-ID: <529181.patch.29e1bd848dfd@nixpkgs.nixlore.dev>
In-Reply-To: <529181@nixpkgs.nixlore.dev>
References: <529181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529181/commits/29e1bd848dfd7a55a56103f7ca5006111f673f4c
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easyprocess/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/easyprocess/default.nix b/pkgs/development/python-modules/easyprocess/default.nix
index 0fc404031bbb..30d28ae539d1 100644
--- a/pkgs/development/python-modules/easyprocess/default.nix
+++ b/pkgs/development/python-modules/easyprocess/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage (finalAtrrs: {
   version = "1.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "EasyProcess";
     inherit (finalAtrrs) version;
