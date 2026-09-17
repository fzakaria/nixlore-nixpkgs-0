From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otpclient: 5.1.8 -> 5.3.3
Date: Thu, 17 Sep 2026 02:18:45 +0000
Message-ID: <564081.patch.bb4b66c9d803@nixpkgs.nixlore.dev>
In-Reply-To: <564081@nixpkgs.nixlore.dev>
References: <564081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564081/commits/bb4b66c9d8035843844ce05f114253e16ea11ca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otpclient/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/otpclient/package.nix b/pkgs/by-name/ot/otpclient/package.nix
index b9752da70634..686211ac5c34 100644
--- a/pkgs/by-name/ot/otpclient/package.nix
+++ b/pkgs/by-name/ot/otpclient/package.nix
@@ -20,7 +20,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "otpclient";
-  version = "5.1.8";
+  version = "5.3.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "paolostivanin";
     repo = "otpclient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8I74ip2ysPa5ll1R1O9kgZEwR2wMW6oAzcE3g1SMwvA=";
+    hash = "sha256-z1Eo6XjAv8YKkCW38BexFlXAW/FVaoh5KmImqz/+MUg=";
   };
 
   nativeBuildInputs = [
