From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.seekpath: 2.2.1 -> 2.2.2
Date: Tue, 29 Sep 2026 10:25:20 +0000
Message-ID: <568207.patch.67f4ff732f3b@nixpkgs.nixlore.dev>
In-Reply-To: <568207@nixpkgs.nixlore.dev>
References: <568207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568207/commits/67f4ff732f3bc1258319edc9d2c26de0954e5b02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seekpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index e526b3c01bf3..569b8a43e0ac 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "seekpath";
-  version = "2.2.1";
+  version = "2.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "materialscloud-org";
     repo = "seekpath";
     tag = "v${version}";
-    hash = "sha256-yz9IX68AmFP8P8uzZMKa4d/pdzbOm0IcQsZMvC7MuSU=";
+    hash = "sha256-0Y3vIh2fv3kjPvYWFkwt4y7QPUe1Evyh/NK4B+BJx+o=";
   };
 
   env.LC_ALL = "en_US.utf-8";
