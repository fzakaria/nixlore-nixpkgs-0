From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineconemc: 11.1.1 -> 11.1.2
Date: Sat, 21 Nov 2026 13:52:42 +0000
Message-ID: <591327.patch.69e9cfe5ac5c@nixpkgs.nixlore.dev>
In-Reply-To: <591327@nixpkgs.nixlore.dev>
References: <591327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591327/commits/69e9cfe5ac5cc8d7bab36016080b016d4b7eceb0
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pineconemc-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
index a6b8382a729b..3ceba3ba94fb 100644
--- a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
+++ b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pineconemc-unwrapped";
-  version = "11.1.1";
+  version = "11.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     # pulls libnbtplusplus (git submodule) at the exact commit the fork pins
     fetchSubmodules = true;
-    hash = "sha256-0zxviSzoCZkrUu9OZTGQe/+pwyGaklHDZYYeyAquVGw=";
+    hash = "sha256-+zat+ecVSlrdDRmlUvU+6RaAsgXCLdtSMsc2oXat2ic=";
   };
 
   # Ensure that instance shortcuts point to our final wrapper, rather than this unwrapped version
