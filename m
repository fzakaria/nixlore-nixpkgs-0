From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coloraide: 8.8.1 -> 8.14
Date: Sun, 28 Jun 2026 01:50:29 +0000
Message-ID: <536175.patch.97d59da3f73e@nixpkgs.nixlore.dev>
In-Reply-To: <536175@nixpkgs.nixlore.dev>
References: <536175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536175/commits/97d59da3f73e03ffc90f693f87d71a58b08edd1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloraide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
index cc2533a56feb..60dbabd52364 100644
--- a/pkgs/development/python-modules/coloraide/default.nix
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -7,7 +7,7 @@
   typing-extensions,
 }:
 let
-  version = "8.8.1";
+  version = "8.14";
 in
 buildPythonPackage {
   pname = "coloraide";
@@ -18,7 +18,7 @@ buildPythonPackage {
     owner = "facelessuser";
     repo = "coloraide";
     tag = version;
-    hash = "sha256-a6FAMtvJMKkMfJVNjlxb7ayIPVZwsGYktO9bkRJjmL4=";
+    hash = "sha256-a47ccWCixhORgNuo5QZUp4b8Sog0yQYk4jTi1gpksDo=";
   };
 
   build-system = [
