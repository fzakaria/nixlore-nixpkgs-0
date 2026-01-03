From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.bson: 0.5.10 -> 0.5.10-unstable-2025-11-27, fix build
Date: Sat, 03 Jan 2026 09:31:24 +0000
Message-ID: <476538.patch.66cdfb20d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <476538@nixpkgs.nixlore.dev>
References: <476538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476538/commits/66cdfb20d9a66372c991c1eb78a470d585f86cb5
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bson/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
index c7fc3443f7c5..eb8fa9f20ec4 100644
--- a/pkgs/development/python-modules/bson/default.nix
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -7,16 +7,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "bson";
-  version = "0.5.10";
+  version = "0.5.10-unstable-2025-11-27";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "py-bson";
     repo = "bson";
-    tag = version;
-    hash = "sha256-mirRpo27RoOBlwxVOKnHaDIzJOErp7c2VxCOunUm/u4=";
+    rev = "4e6b4c206f7204034ef74bff8ae84a95d76d1684";
+    hash = "sha256-SNtCd97DoCh/w6q7vbTskSHuPCxwMy3/2Dky7F5arQQ=";
   };
 
   postPatch = ''
