From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.beetcamp: 0.23.0 -> 0.24.0
Date: Sun, 08 Mar 2026 00:40:49 +0000
Message-ID: <497752.patch.a8513eb0a26b@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752/commits/a8513eb0a26bb00e7daae3aa6981946deba9eaf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snejus/beetcamp/compare/0.23.0...0.24.0

Doesn't fix the test failures present since beets was updated
previously.
---
 pkgs/development/python-modules/beetcamp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 723a081fe014..a694f25c2c3c 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  version = "0.23.0";
+  version = "0.24.0";
 in
 buildPythonPackage {
   pname = "beetcamp";
@@ -28,7 +28,7 @@ buildPythonPackage {
     owner = "snejus";
     repo = "beetcamp";
     tag = version;
-    hash = "sha256-8FEDpobEGZ0Lw1+JRoFIEe3AuiuX7dwsRab+P3hC3W0=";
+    hash = "sha256-8SsdBxDgPn3CIKjyYV68/5GbMnOYv/oIg3/DoUeG30k=";
   };
 
   patches = [
