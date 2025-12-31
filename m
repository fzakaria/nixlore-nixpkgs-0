From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sqlmodel: update `meta` urls
Date: Wed, 31 Dec 2025 11:12:40 +0000
Message-ID: <475566.patch.684e7bc4c7ef@nixpkgs.nixlore.dev>
In-Reply-To: <475566@nixpkgs.nixlore.dev>
References: <475566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475566/commits/684e7bc4c7efee864b842588f5ac260d04a5b9a9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 28674628e41e..174c24138d48 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -49,8 +49,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to work with SQL databases";
-    homepage = "https://github.com/tiangolo/sqlmodel";
-    changelog = "https://github.com/tiangolo/sqlmodel/releases/tag/${version}";
+    homepage = "https://github.com/fastapi/sqlmodel";
+    changelog = "https://github.com/fastapi/sqlmodel/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
