From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: 3.3.4 -> 3.3.5
Date: Mon, 07 Sep 2026 00:26:02 +0000
Message-ID: <560729.patch.77ad8ec37ee0@nixpkgs.nixlore.dev>
In-Reply-To: <560729@nixpkgs.nixlore.dev>
References: <560729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560729/commits/77ad8ec37ee0677e21fb412f1ce1731998f8247e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg/blob/3.3.5/docs/news.rst#current-release
---
 pkgs/development/python-modules/psycopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 4e4200f9adba..120fc3ea0b77 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -34,14 +34,14 @@
 
 let
   pname = "psycopg";
-  version = "3.3.4";
+  version = "3.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-hHgswbqaoQRQrUxhNFG6tfmlap1mVUo/OkNsWF686U4=";
+    hash = "sha256-yjfLoichILaKocoAP3IUwkGGJPq910r8qvpdif/oONA=";
   };
 
   patches = [
