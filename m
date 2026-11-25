From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosql: 16.0 -> 16.2
Date: Wed, 25 Nov 2026 08:05:43 +0000
Message-ID: <592917.patch.0798a51ddc0f@nixpkgs.nixlore.dev>
In-Reply-To: <592917@nixpkgs.nixlore.dev>
References: <592917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592917/commits/0798a51ddc0fa55cd9fb17320084cacc13f08b5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index abc3ff21bf40..f1cd3cf76fd3 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aiosql";
-  version = "16.0";
+  version = "16.2";
   pyproject = true;
 
   outputs = [
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "nackjicholson";
     repo = "aiosql";
     tag = version;
-    hash = "sha256-NdzlXvbSefZxdCp9tKK1ABl7+eLK0IQFnpdZQfiXHTQ=";
+    hash = "sha256-eOpQ06ZArYQ0IqonUuUJRES8Q/zoyp7oG4YV2jSTjS4=";
   };
 
   sphinxRoot = "docs/source";
