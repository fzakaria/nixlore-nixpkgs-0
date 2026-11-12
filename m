From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosql: 15.0 -> 16.0
Date: Thu, 12 Nov 2026 21:47:35 +0000
Message-ID: <587392.patch.e47ddeb3da8f@nixpkgs.nixlore.dev>
In-Reply-To: <587392@nixpkgs.nixlore.dev>
References: <587392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587392/commits/e47ddeb3da8f43e688141ffa42c0204dd47a3e04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index 245c992348c0..abc3ff21bf40 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aiosql";
-  version = "15.0";
+  version = "16.0";
   pyproject = true;
 
   outputs = [
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "nackjicholson";
     repo = "aiosql";
     tag = version;
-    hash = "sha256-zKKp37tM0pBnWJuLmQhoQpWnUinLG/Nmnpv1rdM8wYM=";
+    hash = "sha256-NdzlXvbSefZxdCp9tKK1ABl7+eLK0IQFnpdZQfiXHTQ=";
   };
 
   sphinxRoot = "docs/source";
