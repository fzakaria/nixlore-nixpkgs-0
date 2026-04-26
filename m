From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addwater: 1.2.9.1 -> 1.3
Date: Sun, 26 Apr 2026 18:57:12 +0000
Message-ID: <513763.patch.b2a801ce5454@nixpkgs.nixlore.dev>
In-Reply-To: <513763@nixpkgs.nixlore.dev>
References: <513763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513763/commits/b2a801ce5454c6091062fc935dc2b4cc3ddbae9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addwater/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/addwater/package.nix b/pkgs/by-name/ad/addwater/package.nix
index c62e8f80c977..34a4a8b68c09 100644
--- a/pkgs/by-name/ad/addwater/package.nix
+++ b/pkgs/by-name/ad/addwater/package.nix
@@ -15,7 +15,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "addwater";
-  version = "1.2.9.1";
+  version = "1.3";
   # built with meson, not a python format
   pyproject = false;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "largestgithubuseronearth";
     repo = "addwater";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MzazCEYJJNKLeQza9dxWCPBjBG8t2kW6UjttTZvUK1E=";
+    hash = "sha256-ynfBP3yFw4g8ebnKKyQDdmCB7APYVgvuedcu/x5lO9w=";
   };
 
   buildInputs = [
