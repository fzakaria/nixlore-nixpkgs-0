From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: 0.9.0 -> 0.10.0
Date: Tue, 22 Sep 2026 07:28:18 +0000
Message-ID: <565766.patch.4245e69e7b1e@nixpkgs.nixlore.dev>
In-Reply-To: <565766@nixpkgs.nixlore.dev>
References: <565766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565766/commits/4245e69e7b1e50b009c0f112599fe2f6038b1460
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 2a06817ab54f..2dfef6495eb6 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -16,7 +16,7 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "miru";
-  version = "0.9.0";
+  version = "0.10.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vaishnav-Sabari-Girish";
     repo = "miru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XisZviSoahwkMV93wR+/3qmGSBa8BXbcmbwgeRdLiTE=";
+    hash = "sha256-B36ghkX+8w008ZVZ5XOQcu928mVHHK8CTQ+KUdpa5Pc=";
   };
 
   nativeBuildInputs = [
