From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: 0.10.0 -> 0.11.0
Date: Sun, 27 Sep 2026 16:41:46 +0000
Message-ID: <567556.patch.4eeb0e431b17@nixpkgs.nixlore.dev>
In-Reply-To: <567556@nixpkgs.nixlore.dev>
References: <567556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567556/commits/4eeb0e431b1775c3edf85bc9bfc6313abfad26b2
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 2dfef6495eb6..6cd51900611e 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -14,9 +14,8 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-
   pname = "miru";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vaishnav-Sabari-Girish";
     repo = "miru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B36ghkX+8w008ZVZ5XOQcu928mVHHK8CTQ+KUdpa5Pc=";
+    hash = "sha256-iCOOejuECykncjd6RCrJ4wpsaJKUg0RgFiBEQbprsiA=";
   };
 
   nativeBuildInputs = [
