From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.parsedmarc: Clean up pythonRelaxDeps
Date: Wed, 23 Sep 2026 18:14:38 +0000
Message-ID: <566282.patch.a6a04aa8d76f@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/a6a04aa8d76f30edd1070229abb982d1445f6104
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 5829322adeec..e4b743564bcc 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -68,11 +68,6 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "elasticsearch"
-    "elasticsearch-dsl"
-  ];
-
   dependencies = [
     azure-identity
     azure-monitor-ingestion
