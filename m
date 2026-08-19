From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitstruct: 8.22.1 -> 8.24.0
Date: Wed, 19 Aug 2026 16:10:14 +0000
Message-ID: <554354.patch.eeb5a88475ec@nixpkgs.nixlore.dev>
In-Reply-To: <554354@nixpkgs.nixlore.dev>
References: <554354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554354/commits/eeb5a88475ecdd5d48352a8cb9c5b98d9c0a6dce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 2954b0a77a19..f988b03ac961 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bitstruct";
-  version = "8.22.1";
+  version = "8.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "bitstruct";
     tag = version;
-    hash = "sha256-Egiac+1x3HaaGV6ThjChfjKbT0WvQDb1EMuyOxLY7Kg=";
+    hash = "sha256-SJvXtBZHOPlL0WK8xNxyKQ/Sncf5fv3poxbRtiaMUlM=";
   };
 
   build-system = [
