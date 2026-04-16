From: "Ruya" <junaidtitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] cozempic: 1.8.16 -> 1.8.17
Date: Thu, 16 Apr 2026 08:57:11 +0000
Message-ID: <510534.patch.c9ad22f75649@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/c9ad22f756495afb4322342ca26e04bc5a9284db
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 7cfd1566319c..0003240662a9 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.16";
+  version = "1.8.17";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zx/4XZLWYFIdtWehHt5mra4mGcr76raivopBk3G0NL8=";
+    hash = "sha256-ndCbf0FuHs57ksBKf2HSVexLkB7hX1S+0bLY3sMHsqQ=";
   };
 
   build-system = [ python3Packages.setuptools ];
