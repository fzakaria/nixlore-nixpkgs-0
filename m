From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gviz-api: enable __structuredAttrs
Date: Wed, 10 Jun 2026 14:45:08 +0000
Message-ID: <530391.patch.65890f658b7b@nixpkgs.nixlore.dev>
In-Reply-To: <530391@nixpkgs.nixlore.dev>
References: <530391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530391/commits/65890f658b7b2664d04a2b63a2eadb2cc4ab44b4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gviz-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gviz-api/default.nix b/pkgs/development/python-modules/gviz-api/default.nix
index 33b33ca8b059..8c43df04f95f 100644
--- a/pkgs/development/python-modules/gviz-api/default.nix
+++ b/pkgs/development/python-modules/gviz-api/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.10.0";
   format = "wheel";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     format = "wheel";
