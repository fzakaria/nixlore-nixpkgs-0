From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backrefs: 5.9 -> 6.0.1
Date: Mon, 04 Aug 2025 06:31:46 +0000
Message-ID: <430841.patch.bdfcf6ff659b@nixpkgs.nixlore.dev>
In-Reply-To: <430841@nixpkgs.nixlore.dev>
References: <430841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430841/commits/bdfcf6ff659bf7ee946020ae5fedfe42fd065bb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backrefs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/backrefs/default.nix b/pkgs/development/python-modules/backrefs/default.nix
index 2446f8379b04..41d43f18495c 100644
--- a/pkgs/development/python-modules/backrefs/default.nix
+++ b/pkgs/development/python-modules/backrefs/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "backrefs";
-  version = "5.9";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facelessuser";
     repo = "backrefs";
     tag = version;
-    hash = "sha256-W75JLoBn990PoO3Ej3nb3BjOGm0c71o8hDDBUFWr8i4=";
+    hash = "sha256-7kB8z8pNU6eLuz4eSYXkSDL5npowlYsm0hjjh8zcAK0=";
   };
 
   build-system = [
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Wrapper around re or regex that adds additional back references";
     homepage = "https://github.com/facelessuser/backrefs";
-    changelog = "https://github.com/facelessuser/backrefs/releases/tag/${version}";
+    changelog = "https://github.com/facelessuser/backrefs/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
   };
