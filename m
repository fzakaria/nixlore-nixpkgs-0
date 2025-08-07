From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotas: 0.11.0 -> 0.11.2
Date: Thu, 07 Aug 2025 18:38:48 +0000
Message-ID: <431816.patch.66edfb702304@nixpkgs.nixlore.dev>
In-Reply-To: <431816@nixpkgs.nixlore.dev>
References: <431816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431816/commits/66edfb702304d287cd73fdd1f29456ee92ec230a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66ac644511bf9d0d277ec4f3f021c5d66e28e147)
---
 pkgs/by-name/io/iotas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 79ec2898aefd..eb3c7776c320 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -20,7 +20,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "iotas";
-  version = "0.11.0";
+  version = "0.11.2";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "World";
     repo = "iotas";
     tag = version;
-    hash = "sha256-9YYKVBjidHBWyUqFvxo3tNx5DQkpililCDLZofESYRw=";
+    hash = "sha256-nDmofssoaB3BKh6X3Lpi5xftyo9Zw3IUoD3wte0wPM4=";
   };
 
   nativeBuildInputs = [
