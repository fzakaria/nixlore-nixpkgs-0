From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.css-parser: enable __structuredAttrs
Date: Sun, 19 Jul 2026 21:59:27 +0000
Message-ID: <543632.patch.50c67d6ef140@nixpkgs.nixlore.dev>
In-Reply-To: <543632@nixpkgs.nixlore.dev>
References: <543632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543632/commits/50c67d6ef14004a47e2164d436236fda7d0f1e1b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/development/python-modules/css-parser/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
index a5ef090d5df9..1b2f933ff2dd 100644
--- a/pkgs/development/python-modules/css-parser/default.nix
+++ b/pkgs/development/python-modules/css-parser/default.nix
@@ -10,6 +10,7 @@ buildPythonPackage (finalAttrs: {
   pname = "css-parser";
   version = "1.0.10";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
