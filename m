From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.srctools: 2.6.2 -> 2.7.0
Date: Sat, 09 May 2026 09:08:46 +0000
Message-ID: <518330.patch.b47b76e7a868@nixpkgs.nixlore.dev>
In-Reply-To: <518330@nixpkgs.nixlore.dev>
References: <518330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518330/commits/b47b76e7a868e4bf5103b31d3a188c8b6d7b4b1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/srctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/srctools/default.nix b/pkgs/development/python-modules/srctools/default.nix
index 4199ce8c352c..b25e39f99b20 100644
--- a/pkgs/development/python-modules/srctools/default.nix
+++ b/pkgs/development/python-modules/srctools/default.nix
@@ -15,7 +15,7 @@
 }:
 let
   pname = "srctools";
-  version = "2.6.2";
+  version = "2.7.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -23,7 +23,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-c+NmrTntpNTEI782aoC4bNpoKpWe4cqSAkxpYS5HH30=";
+    hash = "sha256-Ht+PUHzOjUNlllan1NvmvRRI7TGq3ws8Uwg8G/yJ9ZE=";
   };
 
   postPatch = ''
