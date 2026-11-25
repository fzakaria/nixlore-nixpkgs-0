From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plaid-python: 46.0.0 -> 47.0.0
Date: Wed, 25 Nov 2026 20:51:13 +0000
Message-ID: <593276.patch.7d7ff27deb1b@nixpkgs.nixlore.dev>
In-Reply-To: <593276@nixpkgs.nixlore.dev>
References: <593276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593276/commits/7d7ff27deb1b1b0524e8f86ffa8f32411c3c0ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plaid-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index ec3a35d9a2ae..9df600927b9f 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plaid-python";
-  version = "46.0.0";
+  version = "47.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "plaid_python";
     inherit (finalAttrs) version;
-    hash = "sha256-8bBsGmU/A3jK9QpAd9Yd42B0slYNRzqMfMFpelgJEOc=";
+    hash = "sha256-fks3OuC6vHQuZz8p+g5iBu/McQP0sRPc9vHr4MwlLmk=";
   };
 
   build-system = [ setuptools ];
