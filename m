From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 28 Jul 2026 20:15:58 +0000
Message-ID: <546811.patch.dfdf15d59a40@nixpkgs.nixlore.dev>
In-Reply-To: <546811@nixpkgs.nixlore.dev>
References: <546811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546811/commits/dfdf15d59a405016fb5ccc48aecbb91028303588
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bqplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index 11d8d7a832a2..76760f6771b2 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "bqplot";
-  version = "0.12.46";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lBdL4+skHJ+h1pelQxMomgvT/ogK3ZbGZA0xY73T0io=";
+    hash = "sha256-3R9Vyb+XGxw+31caI+3s1weqtacsP12sPLmO4jP8YhY=";
   };
 
   # upstream seems in flux for 0.13 release. they seem to want to migrate from
