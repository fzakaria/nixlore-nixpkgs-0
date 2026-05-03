From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bqplot: 0.12.45 -> 0.12.46
Date: Sun, 03 May 2026 16:13:22 +0000
Message-ID: <516147.patch.2f0d77acb5d3@nixpkgs.nixlore.dev>
In-Reply-To: <516147@nixpkgs.nixlore.dev>
References: <516147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516147/commits/2f0d77acb5d37c2172bd29c26d8eaa41ccb38986
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bqplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index b743da34f1d4..11d8d7a832a2 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "bqplot";
-  version = "0.12.45";
+  version = "0.12.46";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7eAOn999kuQ8wtG5aRx9oXa2IW/dGHyOkvGde+rKXio=";
+    hash = "sha256-lBdL4+skHJ+h1pelQxMomgvT/ogK3ZbGZA0xY73T0io=";
   };
 
   # upstream seems in flux for 0.13 release. they seem to want to migrate from
