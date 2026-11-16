From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirigera: 1.6.0 -> 1.6.1
Date: Mon, 16 Nov 2026 12:18:16 +0000
Message-ID: <588985.patch.a9a7e4ab6145@nixpkgs.nixlore.dev>
In-Reply-To: <588985@nixpkgs.nixlore.dev>
References: <588985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588985/commits/a9a7e4ab61459e8f0059127c5ab331adbd82cecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dirigera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index 824fc816d8b7..3411cde15635 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dirigera";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NiQNFW61YCUiFDQxaA3Kdi23039JrEgNyvUa8AoSZJc=";
+    hash = "sha256-P7KSdgis69EoAXqrHtkmBQEsutJ6dJmXtqisxazbl10=";
   };
 
   build-system = [ setuptools ];
