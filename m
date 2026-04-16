From: "Junaid Q" <j@junaidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cozempic: 1.8.14
Date: Thu, 16 Apr 2026 08:57:09 +0000
Message-ID: <510534.patch.699088eb6f74@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/699088eb6f742b65ee8be13a932cf6603a5fd507
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 86bc0d4cbdcc..bc86f5e07e17 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.13";
+  version = "1.8.14";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VzqYkuNJY65GCI9EXQaFmsxyc1Uhp8goOMnac7FY9lg=";
+    hash = "sha256-nJg6+szDefUFpMDXASUBtaWhD5LA+deFzq0Fg2ANPf4=";
   };
 
   build-system = [ python3Packages.setuptools ];
